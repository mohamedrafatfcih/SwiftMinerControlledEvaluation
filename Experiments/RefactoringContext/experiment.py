"""Build and score a frozen, independently labeled SwiftMiner study."""

import argparse
from collections import Counter, defaultdict
import hashlib
import json
import math
from pathlib import Path, PurePosixPath
import random
import re
from statistics import quantiles
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
DEFAULT_DATASET = HERE.parents[1]
DEFAULT_MINER_REPO = DEFAULT_DATASET.parent / "SwiftMiner"
CATALOG_SOURCE = Path("Sources/SwiftMinerCore/Refactorings/RefactoringType.swift")
CASE_ID = re.compile(r"[A-Za-z0-9_-]+")
POSITIVE_SCENARIOS = (
    "clear_positive", "realistic_variant", "ambiguous_candidates", "multiple_instances",
)
NEGATIVE_SCENARIOS = ("near_miss", "negative_control")
SCENARIOS = (*POSITIVE_SCENARIOS, *NEGATIVE_SCENARIOS, "mixed_edits")
CONTEXT_KINDS = ("ordinary", "refactoring")
PLACEMENTS = ("same_file", "different_file")
SAMPLE_TARGET = 100
INTERVAL_TARGET = 0.10
TIMEOUT = 120
MISSING = object()


def check(condition, message):
    if not condition:
        raise ValueError(message)


def read_json(path):
    return json.loads(path.read_text(encoding="utf-8"))


def write_json(path, value):
    path.write_text(json.dumps(value, indent=2, sort_keys=True) + "\n", encoding="utf-8")


def sha256(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def catalog(miner_repo=DEFAULT_MINER_REPO):
    # The production enum supplies the public identifiers and wire names only.
    source = miner_repo / CATALOG_SOURCE
    check(source.is_file(), f"SwiftMiner catalog missing at {source}. Pass --miner-repo with the miner checkout.")
    contents = source.read_text(encoding="utf-8")
    declaration, implementation = contents.split("/// Legacy spelling", 1)
    declaration = declaration.split("public enum RefactoringType:", 1)[1]
    names = re.findall(r"^    case (\w+)\s*$", declaration, re.M)
    wire = dict(re.findall(r'case \.(\w+):\s*return "([^"]+)"', implementation))
    rubric = {}
    for line in (HERE / "rubric.txt").read_text().splitlines():
        if line and not line.startswith("#"):
            name, definition = (part.strip() for part in line.split("|", 1))
            check(name not in rubric and definition, f"Invalid or duplicate rubric entry: {name}")
            rubric[name] = definition
    check(len(names) == 160 and len(set(names)) == 160, "Catalog changed: review the study design")
    check(set(names) == set(wire) == set(rubric), "Catalog, wire names, and rubric disagree")
    check(len(set(wire.values())) == 160, "Reported type names are ambiguous")
    return {name: {"wire": wire[name], "definition": rubric[name]} for name in sorted(names)}


def design_matrix(types):
    return {
        name: {
            **definition,
            "scenarios": {scenario: "required" for scenario in SCENARIOS},
            "context_placements": {
                "same_file": "inapplicable: the target file exists in only one snapshot"
                if name in {"addFile", "removeFile"} else "required",
                "different_file": "required",
            },
        }
        for name, definition in types.items()
    }


def matrix_table(matrix):
    rows = [
        ("type", *SCENARIOS, "same_file_context", "different_file_context"),
        *((target, *entry["scenarios"].values(), *entry["context_placements"].values())
          for target, entry in matrix.items()),
    ]
    return "\n".join("\t".join(row) for row in rows) + "\n"


def record_set(directory, key):
    result = {}
    for path in sorted(directory.glob("*.json")):
        payload = read_json(path)
        records = [payload] if isinstance(payload, dict) else payload
        for record in records:
            identifier = record[key]
            check(identifier not in result, f"Duplicate {key}: {identifier}")
            result[identifier] = record
    return result


def validate_snapshot(snapshot):
    check(isinstance(snapshot, dict), "Snapshot must map Swift paths to source text")
    for path, content in snapshot.items():
        relative = PurePosixPath(path)
        check(path == relative.as_posix() and not relative.is_absolute() and ".." not in relative.parts
              and relative.suffix == ".swift" and isinstance(content, str), f"Invalid Swift path: {path}")
        check(not any(str(parent) in snapshot for parent in relative.parents),
              f"File/directory conflict at {path}")


def fixture_source(path, case_directory):
    check(path.resolve().is_relative_to(case_directory.resolve()) and not path.is_symlink() and path.is_file(),
          f"Missing or invalid Swift fixture: {path}")
    return path.read_bytes().decode("utf-8")


def load_case(directory):
    manifest = directory / "case.json"
    check(not directory.is_symlink() and not manifest.is_symlink(), f"Symlinked case manifest: {manifest}")
    case = read_json(manifest)
    check(isinstance(case, dict) and not ({"before", "after"} & case.keys()),
          f"Use Swift files for snapshot sources: {manifest}")
    identifier = case["id"]
    check(identifier == directory.name and CASE_ID.fullmatch(identifier),
          f"Invalid case ID or directory name: {directory}")
    files = case.pop("files")
    check(isinstance(files, dict) and set(files) == {"before", "after"},
          f"Declare both snapshot file lists: {identifier}")
    for side, paths in files.items():
        check(isinstance(paths, list) and all(isinstance(path, str) for path in paths)
              and len(set(paths)) == len(paths), f"Invalid snapshot file list: {identifier}/{side}")
        validate_snapshot(dict.fromkeys(paths, ""))
        snapshot = directory / side
        actual = {path.relative_to(snapshot).as_posix() for path in snapshot.rglob("*.swift")}
        check(set(paths) == actual, f"Swift files differ from the manifest: {identifier}/{side}")
        case[side] = {path: fixture_source(snapshot / path, directory) for path in paths}
    for context in case.get("contexts", []):
        check(not ({"old", "new"} & context.keys())
              and context["kind"] in CONTEXT_KINDS and context["placement"] in PLACEMENTS,
              f"Invalid context fixture: {identifier}")
        variant = directory / "contexts" / context["kind"] / context["placement"]
        for version in ("old", "new"):
            context[version] = fixture_source(variant / f"{version}.swift", directory)
    return case


def comparisons(case, matrix):
    identifier, target, scenario = (case[key] for key in ("id", "target", "scenario"))
    before, isolated = case["before"], case["after"]
    check(target in matrix and scenario != "mixed_edits" and matrix[target]["scenarios"].get(scenario) == "required",
          f"Invalid or inapplicable target scenario: {identifier}")
    check(bool(case["family"]), f"Missing case family: {identifier}")
    validate_snapshot(before)
    validate_snapshot(isolated)
    yield "isolated", before, isolated
    placements = matrix[target]["context_placements"]
    seen = set()
    for context in case.get("contexts", []):
        kind, placement = context["kind"], context["placement"]
        name = f"{kind}/{placement}"
        check(kind in CONTEXT_KINDS and placements.get(placement) == "required" and name not in seen,
              f"Invalid or duplicate context {name} for {identifier}")
        seen.add(name)
        path, old, new = context["path"], context["old"], context["new"]
        before_path = context.get("before_path", path)
        if before_path != path:
            check(target == "fileRename" and placement == "same_file"
                  and before_path not in isolated and path not in before,
                  f"Different context paths require a renamed target file: {identifier}/{name}")
        check(before_path in before and path in isolated and old and old != new,
              f"Context must be an edit in a surviving logical file: {identifier}/{name}")
        check(before[before_path].count(old) == isolated[path].count(old) == 1,
              f"Context must edit the same unique source fragment: {identifier}/{name}")
        target_path = before_path != path or before[before_path] != isolated[path]
        check(target_path == (placement == "same_file"),
              f"Context file does not match its placement: {identifier}/{name}")
        yield "mixed/" + name, before, {**isolated, path: isolated[path].replace(old, new, 1)}
        yield "control/" + name, before, {**before, before_path: before[before_path].replace(old, new, 1)}


def stable_events(events):
    return sorted(json.dumps(event, sort_keys=True) for event in events)


def validate_events(events, types):
    check(isinstance(events, list), "Expected a list of labeled events")
    for event in events:
        check(set(event) == {"type", "origin", "evidence"}, f"Invalid event fields: {event}")
        check(event["type"] in types and event["origin"] in {"base", "context"}, f"Invalid event: {event}")
        evidence = event["evidence"]
        check(isinstance(evidence, dict) and evidence, f"Missing entity evidence: {event}")
        for pointer, value in evidence.items():
            scalar = type(value) in {str, int, bool} and value != ""
            group = isinstance(value, list) and value and all(isinstance(name, str) and name for name in value)
            enum_case = value == {}
            check(pointer.startswith("/") and pointer.split("/")[1] not in {"", "type", "category"}
                  and (scalar or group or enum_case),
                  f"Evidence must identify entity fields: {event}")
    identities = [{key: event[key] for key in ("type", "evidence")} for event in events]
    check(len(set(stable_events(identities))) == len(events), "Duplicate ground-truth entity evidence")


def label_digest(case):
    data = json.dumps(case, sort_keys=True, separators=(",", ":")).encode()
    return hashlib.sha256(data).hexdigest()


def checked_label_record(case, conditions, record, types):
    check(record["case_sha256"] == label_digest(case),
          f"Labels refer to a different case version: {case['id']}")
    labels = record["conditions"]
    check(set(labels) == {item[0] for item in conditions}, f"Label every condition: {case['id']}")
    for events in labels.values():
        validate_events(events, types)
    return labels


def reviewed_labels(case, conditions, reviews, types):
    entries = [source.get(case["id"]) for source in reviews]
    if any(entry is None for entry in entries):
        return None
    first, second, final = entries
    check(first["reviewer"].strip() and second["reviewer"].strip()
          and first["reviewer"] != second["reviewer"], f"Two distinct reviewers required: {case['id']}")
    first_labels, second_labels, result = [checked_label_record(case, conditions, entry, types) for entry in entries]
    for condition in result:
        disagreement = len({tuple(stable_events(labels[condition])) for labels in (first_labels, second_labels, result)}) > 1
        check(not disagreement or final.get("resolutions", {}).get(condition, "").strip(),
              f"Document the label resolution for {case['id']}/{condition}")
    return validate_case_labels(case, result)


def validate_case_labels(case, result):
    for condition, events in result.items():
        if condition == "isolated":
            check(all(event["origin"] == "base" for event in events),
                  f"Isolated run contains context labels: {case['id']}")
            count = sum(event["type"] == case["target"] for event in events)
            scenario = case["scenario"]
            check(count >= (2 if scenario == "multiple_instances" else 1)
                  if scenario not in NEGATIVE_SCENARIOS else count == 0,
                  f"Ground truth disagrees with scenario: {case['id']}")
            check(scenario != "negative_control" or not events,
                  f"Negative control contains events: {case['id']}")
        elif condition.startswith("control/"):
            check(all(event["origin"] == "context" for event in events)
                  and bool(events) == condition.startswith("control/refactoring/"),
                  f"Context-only ground truth disagrees with the context kind: {case['id']}")
    for condition, events in result.items():
        if condition.startswith("mixed/"):
            base = Counter(event["type"] for event in events if event["origin"] == "base")
            context = Counter(event["type"] for event in events if event["origin"] == "context")
            control = "control/" + condition.removeprefix("mixed/")
            check(base == Counter(event["type"] for event in result["isolated"])
                  and context == Counter(event["type"] for event in result[control]),
                  f"Mixed labels must preserve base and control events: {case['id']}/{condition}")
    return result


def load_study(dataset, miner_repo=DEFAULT_MINER_REPO):
    types = catalog(miner_repo)
    matrix = design_matrix(types)
    check((HERE / "matrix.tsv").read_text() == matrix_table(matrix),
          "Update and review the matrix before authoring cases")
    manifests = sorted((dataset / "cases").glob("*/case.json"))
    check(manifests, f"No case manifests in {dataset}. Pass --dataset with the separate corpus repository.")
    review_directory = dataset / "reviews"
    case_ids = {path.parent.name for path in manifests}
    published_directory = review_directory / "labels"
    if published_directory.is_dir():
        published = record_set(published_directory, "case")
        check(published.keys() <= case_ids, "Scoring labels reference an unknown case")
        drafts = {}
    else:
        published = None
        reviews = [record_set(review_directory / role, "case")
                   for role in ("first", "second", "adjudicated")]
        drafts = record_set(review_directory / "drafts", "case")
        check(all(set(review) <= case_ids for review in reviews), "Review references an unknown case")
        check(drafts.keys() <= case_ids, "Draft label references an unknown case")
    prepared = {}
    authored_coverage = defaultdict(set)
    coverage = defaultdict(set)
    support = defaultdict(set)
    authored_contexts = defaultdict(Counter)
    contexts = defaultdict(Counter)
    draft_labeled = 0
    stale_drafts = []
    fingerprints = set()
    for manifest in manifests:
        case = load_case(manifest.parent)
        identifier = case["id"]
        conditions = list(comparisons(case, matrix))
        fingerprint = json.dumps([case["before"], case["after"]], sort_keys=True)
        check(fingerprint not in fingerprints, f"Duplicate before/after snapshots: {identifier}")
        fingerprints.add(fingerprint)
        if published is None:
            labels = reviewed_labels(case, conditions, reviews, types)
        elif identifier in published:
            labels = validate_case_labels(case, checked_label_record(case, conditions, published[identifier], types))
        else:
            labels = None
        prepared[identifier] = (case, conditions, labels)
        if labels is None and identifier in drafts:
            draft = drafts[identifier]
            check(draft["target"] == case["target"] and draft["status"] == "draft",
                  f"Invalid draft label for {identifier}")
            if draft["case_sha256"] == label_digest(case) and draft["conditions"].keys() == {
                name for name, _, _ in conditions
            }:
                draft_labeled += 1
            else:
                stale_drafts.append(identifier)
        scenario, target = case["scenario"], case["target"]
        polarity = "negative" if scenario in NEGATIVE_SCENARIOS else "positive"
        authored_coverage[target].add(scenario)
        if labels is not None:
            coverage[target].add(scenario)
            if any(event["type"] == target for event in labels["isolated"]):
                support[target].add(case["family"])
        for condition, _, _ in conditions:
            if condition.startswith("mixed/"):
                name = condition.removeprefix("mixed/")
                authored_coverage[target].add("mixed_edits")
                authored_contexts[target][polarity, name] += 1
                if labels is not None:
                    coverage[target].add("mixed_edits")
                    contexts[target][polarity, name] += 1

    def balanced(counts):
        return all(min(polarity.values()) > 0 and max(polarity.values()) - min(polarity.values()) <= 1
                   for polarity in counts.values())

    by_type = {}
    for target, definition in matrix.items():
        required_scenarios = {name for name, status in definition["scenarios"].items() if status == "required"}
        required = [f"{kind}/{placement}" for kind in CONTEXT_KINDS for placement in PLACEMENTS
                    if definition["context_placements"][placement] == "required"]
        context_counts = {polarity: {name: contexts[target][polarity, name] for name in required}
                          for polarity in ("positive", "negative")}
        authored_counts = {polarity: {name: authored_contexts[target][polarity, name] for name in required}
                           for polarity in ("positive", "negative")}
        by_type[target] = {
            "missing_authored_scenarios": sorted(required_scenarios - authored_coverage[target]),
            "missing_scenarios": sorted(required_scenarios - coverage[target]),
            "independent_positive_families": len(support[target]),
            "below_sample_target": len(support[target]) < SAMPLE_TARGET,
            "authored_context_balanced": balanced(authored_counts),
            "context_counts": context_counts,
            "context_balanced": balanced(context_counts),
        }
    audit = {
        "catalog_types": len(matrix),
        "required_cells": sum(status == "required" for entry in matrix.values() for status in entry["scenarios"].values()),
        "authored_cells": sum(map(len, authored_coverage.values())),
        "authored_coverage_complete": all(not item["missing_authored_scenarios"] and item["authored_context_balanced"]
                                          for item in by_type.values()),
        "reviewed_cells": sum(map(len, coverage.values())),
        "authored_cases": len(prepared),
        "planned_comparisons": sum(len(conditions) for _, conditions, _ in prepared.values()),
        "authored_target_types": len({case["target"] for case, _, _ in prepared.values()}),
        "draft_labeled_cases": draft_labeled,
        "stale_draft_labels": stale_drafts,
        "reviewed_cases": sum(labels is not None for _, _, labels in prepared.values()),
        "unreviewed_cases": [identifier for identifier, (_, _, labels) in prepared.items() if labels is None],
        "coverage_complete": bool(prepared) and all(labels is not None for _, _, labels in prepared.values())
        and all(not item["missing_scenarios"] and item["context_balanced"] for item in by_type.values()),
        "by_type": by_type,
    }
    return types, prepared, audit


def pointer_value(prediction, pointer):
    value = prediction
    for token in pointer.split("/")[1:]:
        token = token.replace("~1", "/").replace("~0", "~")
        if isinstance(value, dict) and token in value:
            value = value[token]
        elif isinstance(value, list) and token.isascii() and token.isdecimal() and int(token) < len(value):
            value = value[int(token)]
        else:
            return MISSING
    return value


def score(events, predictions, wire_names):
    predicted_types = [wire_names[prediction["type"]] for prediction in predictions]
    linked = {}
    candidates = []
    for event in events:
        matching = []
        for index, (prediction, kind) in enumerate(zip(predictions, predicted_types)):
            if kind != event["type"]:
                continue
            for pointer, expected in event["evidence"].items():
                actual = pointer_value(prediction, pointer)
                if type(actual) != type(expected):
                    break
                if isinstance(expected, list):
                    if not all(isinstance(name, str) for name in actual) or Counter(actual) != Counter(expected):
                        break
                elif actual != expected:
                    break
            else:
                matching.append(index)
        candidates.append(matching)

    def assign(label, visited):
        for prediction in candidates[label]:
            if prediction in visited:
                continue
            visited.add(prediction)
            if prediction not in linked or assign(linked[prediction], visited):
                linked[prediction] = label
                return True
        return False

    for label in range(len(events)):
        assign(label, set())

    reference = Counter(event["type"] for event in events)
    detections = Counter(predicted_types)
    correct = Counter(predicted_types[index] for index in linked)
    return {
        "counts": {kind: [correct[kind], detections[kind] - correct[kind], reference[kind] - correct[kind]]
                   for kind in sorted(reference.keys() | detections.keys())},
        "matches": [[label, prediction] for prediction, label in sorted(linked.items())],
    }


def build_identity(miner, miner_repo):
    source_files = [miner_repo / "Package.swift", miner_repo / "Package.resolved"]
    source_files.extend(sorted(path for path in (miner_repo / "Sources").rglob("*") if path.is_file()))
    source_tree = {path.relative_to(miner_repo).as_posix(): sha256(path) for path in source_files}
    return {
        "revision": subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=miner_repo, text=True).strip(),
        "swift": subprocess.check_output(["swift", "--version"], text=True).strip(),
        "source_sha256": label_digest(source_tree),
        "executable_sha256": sha256(miner),
    }


def compare(miner, before, after, destination, directory):
    snapshots = []
    for name, snapshot in (("before", before), ("after", after)):
        snapshot_path = directory / name
        snapshot_path.mkdir()
        for path, contents in snapshot.items():
            output = snapshot_path / path
            output.parent.mkdir(parents=True, exist_ok=True)
            output.write_bytes(contents.encode())
        snapshots.append(str(snapshot_path))
    command = [str(miner), "directories", *snapshots, "--output", "-"]
    try:
        result = subprocess.run(command, capture_output=True, timeout=TIMEOUT)
        destination.with_suffix(".stdout").write_bytes(result.stdout)
        destination.with_suffix(".stderr").write_bytes(result.stderr)
        if result.returncode != 0:
            return command, None, f"exit status {result.returncode}"
        data = json.loads(result.stdout)["refactorings"]
        check(isinstance(data, list) and all(isinstance(item, dict) and "type" in item for item in data),
              "Invalid comparison response")
        return command, data, None
    except subprocess.TimeoutExpired as error:
        destination.with_suffix(".stdout").write_bytes(error.stdout or b"")
        destination.with_suffix(".stderr").write_bytes(error.stderr or b"")
        return command, None, "timeout"
    except (ValueError, KeyError, TypeError, OSError) as error:
        return command, None, str(error)


def add_counts(left, right):
    return tuple(a + b for a, b in zip(left, right))


ZERO = (0, 0, 0)


def ratio(counts, index):
    denominator = counts[0] + counts[index]
    return counts[0] / denominator if denominator else None


def metric_counts(counts):
    return {
        "tp": counts[0], "fp": counts[1], "fn": counts[2],
        "precision": ratio(counts, 1), "recall": ratio(counts, 2),
    }


def interval(samples):
    if len(samples) < 2:
        return None
    cutoffs = quantiles(samples, n=40, method="inclusive")
    return [cutoffs[0], cutoffs[-1]]


def wilson(successes, total):
    if not total:
        return None
    z = 1.959963984540054
    proportion = successes / total
    scale = 1 + z * z / total
    center = (proportion + z * z / (2 * total)) / scale
    margin = z * math.sqrt(proportion * (1 - proportion) / total + z * z / (4 * total * total)) / scale
    return [max(0.0, center - margin), min(1.0, center + margin)]


def summarize(rows, seed, paired=False):
    """Resample whole case families so cases and conditions stay together."""
    width = 2 if paired else 1
    totals = [ZERO] * width
    for row in rows:
        totals = [add_counts(left, right) for left, right in zip(totals, row)]
    single_event = {index: not paired and all(row[0][0] + row[0][index] <= 1 for row in rows)
                    for index in (1, 2)}
    rng = random.Random(seed)
    samples = [[], []]
    if len(rows) >= 2 and not all(single_event.values()):
        for _ in range(1000):
            resampled = rng.choices(rows, k=len(rows))
            sums = [tuple(map(sum, zip(*condition))) for condition in zip(*resampled)]
            for index in (1, 2):
                values = [ratio(item, index) for item in sums]
                if None not in values:
                    samples[index - 1].append(values[-1] - values[0] if paired else values[0])
    report = {"families": len(rows)}
    if paired:
        report["isolated"], report["mixed"] = map(metric_counts, totals)
    else:
        report.update(metric_counts(totals[0]))
    for index, metric in enumerate(("precision", "recall"), start=1):
        values = [ratio(total, index) for total in totals]
        bounds = interval(samples[index - 1]) if len(samples[index - 1]) >= 950 else None
        # With zero observed variation, the resample cannot estimate uncertainty.
        if bounds and bounds[0] == bounds[1]:
            bounds = None
        if single_event[index]:
            bounds = wilson(totals[0][0], totals[0][0] + totals[0][index])
        if paired:
            report[metric + "_delta"] = values[1] - values[0] if None not in values else None
        report[metric + "_interval_95"] = bounds
        report[metric + "_meets_half_width_target"] = bounds is not None and (bounds[1] - bounds[0]) / 2 <= INTERVAL_TARGET
    return report


def report_scores(case_scores, types, seed):
    conditions = defaultdict(lambda: defaultdict(dict))
    for case in case_scores:
        if "counts" in case:
            conditions[case["condition"]][case["case"]] = case
    blocks = {}
    for name, records in sorted(conditions.items()):
        if name.startswith("control/"):
            continue
        paired = name.startswith("mixed/")
        families = defaultdict(lambda: defaultdict(lambda: [ZERO] * (2 if paired else 1)))
        target_only = defaultdict(lambda: [ZERO, ZERO])
        for identifier, record in records.items():
            if paired and identifier not in conditions["isolated"]:
                continue
            pair = [conditions["isolated"][identifier], record] if paired else [record]
            for index, member in enumerate(pair):
                total = ZERO
                for kind, counts in member["counts"].items():
                    row = families[kind][record["family"]]
                    row[index] = add_counts(row[index], counts)
                    total = add_counts(total, counts)
                row = families["overall"][record["family"]]
                row[index] = add_counts(row[index], total)
                if paired:
                    row = target_only[record["family"]]
                    row[index] = add_counts(row[index], member["base_target_counts"])
        blocks[name] = {kind: summarize(list(families[kind].values()), seed, paired)
                        for kind in ("overall", *types)}
        if paired:
            target = summarize(list(target_only.values()), seed, True)
            blocks[name]["paired_base_target_recall"] = {
                "families": target["families"],
                "isolated": {key: target["isolated"][key] for key in ("tp", "fn", "recall")},
                "mixed": {key: target["mixed"][key] for key in ("tp", "fn", "recall")},
                "recall_delta": target["recall_delta"],
                "recall_interval_95": target["recall_interval_95"],
                "recall_meets_half_width_target": target["recall_meets_half_width_target"],
            }
    return blocks


def run_study(args, types, prepared, audit):
    target = getattr(args, "target", None)
    if target is None:
        check(audit["coverage_complete"],
              "Official scoring requires all reviewed scenario cells and balanced contexts. Run audit for details.")
        check(not audit["unreviewed_cases"], "Resolve all label reviews before official scoring")
    else:
        check(target in types, f"Unknown target type: {target}")
        prepared = {identifier: item for identifier, item in prepared.items() if item[0]["target"] == target}
        target_audit = audit["by_type"][target]
        check(prepared and all(labels is not None for _, _, labels in prepared.values())
              and not target_audit["missing_scenarios"] and target_audit["context_balanced"],
              f"Scoring {target} requires reviewed labels for every target case and balanced contexts.")
    miner = args.miner.resolve(strict=True)
    check(sha256(miner) == args.miner_sha256.lower(), "Executable differs from the pinned SHA-256")
    identity = build_identity(miner, args.miner_repo)
    wire = {definition["wire"]: name for name, definition in types.items()}
    frozen = [{"case": case, "labels": labels} for case, _, labels in prepared.values()]
    input_files = [Path(__file__), HERE / "matrix.tsv", HERE / "rubric.txt", HERE / "README.md"]
    input_files.extend(sorted(path for case_id in prepared
                              for path in (args.dataset / "cases" / case_id).rglob("*")
                              if path.is_file() and path.suffix in {".json", ".swift"}))
    input_files.extend(sorted((args.dataset / "reviews").rglob("*.json")))
    input_hashes = [{"file": str(path), "sha256": sha256(path)} for path in input_files]
    study_hash = label_digest([entry["sha256"] for entry in input_hashes])
    args.output.mkdir(parents=True)
    write_json(args.output / "frozen.json", frozen)
    write_json(args.output / "manifest.json", {
        "target": target,
        "build": identity, "dataset_sha256": label_digest(frozen), "study_sha256": study_hash,
        "runner_sha256": sha256(Path(__file__)), "seed": args.seed, "timeout_seconds": TIMEOUT,
        "coverage": audit, "input_files": input_hashes,
    })
    raw = args.output / "raw"
    raw.mkdir()
    jobs = [(case, name, before, after, labels[name]) for case, conditions, labels in prepared.values()
            for name, before, after in conditions]
    random.Random(args.seed).shuffle(jobs)
    case_scores = []
    for index, (case, condition, before, after, events) in enumerate(jobs):
        raw_name = raw / f"{index:06d}"
        with tempfile.TemporaryDirectory(prefix="swiftminer-study-") as directory:
            command, detections, failure = compare(miner, before, after, raw_name, Path(directory))
        record = {"case": case["id"], "family": case["family"], "condition": condition,
                  "target": case["target"], "scenario": case["scenario"],
                  "command": command, "raw": raw_name.name}
        if failure is None:
            try:
                result = score(events, detections, wire)
                record.update(result)
                if condition.startswith("control/"):
                    record["control_matches_labels"] = all(not fp and not fn for _, fp, fn in result["counts"].values())
                matched_labels = {label for label, _ in result["matches"]}
                targets = [i for i, event in enumerate(events)
                           if event["origin"] == "base" and event["type"] == case["target"]]
                matched = sum(index in matched_labels for index in targets)
                record["base_target_counts"] = [matched, 0, len(targets) - matched]
            except (KeyError, TypeError) as error:
                failure = f"unexpected detector output: {error}"
        if failure:
            record["failure"] = failure
        case_scores.append(record)
        with (args.output / "cases.jsonl").open("a", encoding="utf-8") as stream:
            stream.write(json.dumps(record, sort_keys=True) + "\n")
    check(sha256(miner) == identity["executable_sha256"], "Executable changed during the run")
    failures = sum("failure" in record for record in case_scores)
    failed_controls = sum(record.get("control_matches_labels") is False for record in case_scores)
    score_fields = {"case", "condition", "counts", "base_target_counts", "control_matches_labels", "failure"}
    normalized = [{key: value for key, value in record.items() if key in score_fields}
                  for record in sorted(case_scores, key=lambda item: (item["case"], item["condition"]))]
    write_json(args.output / "report.json", {
        "target": target,
        "failures": failures, "scorable_comparisons": len(case_scores) - failures,
        "failed_context_controls": failed_controls, "all_comparisons_scored": not failures,
        "scores_sha256": label_digest(normalized),
        "metrics": report_scores(case_scores, (target,) if target is not None else types, args.seed),
    })
    print(f"{len(case_scores)} comparisons, {failures} command/output failures, {failed_controls} context control discrepancies")
    return bool(failures)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--miner-repo", type=Path, default=DEFAULT_MINER_REPO,
                        help="SwiftMiner source checkout (default: sibling SwiftMiner directory)")
    subcommands = parser.add_subparsers(dest="action", required=True)
    subcommands.add_parser("matrix", help="print the canonical scenario matrix")
    audit = subcommands.add_parser("audit", help="check corpus coverage and review readiness")
    audit.add_argument("--dataset", type=Path, default=DEFAULT_DATASET)
    run = subcommands.add_parser("run", help="execute a fully reviewed, frozen study")
    run.add_argument("--dataset", type=Path, default=DEFAULT_DATASET)
    run.add_argument("--miner", type=Path, required=True)
    run.add_argument("--miner-sha256", required=True)
    run.add_argument("--output", type=Path, required=True)
    run.add_argument("--seed", type=int, default=20261205)
    run.add_argument("--target", help="Score only the reviewed cases for one canonical type")
    args = parser.parse_args()
    args.miner_repo = args.miner_repo.resolve()
    if args.action == "matrix":
        print(matrix_table(design_matrix(catalog(args.miner_repo))), end="")
        return 0
    types, prepared, assessment = load_study(args.dataset, args.miner_repo)
    if args.action == "audit":
        print(json.dumps(assessment, indent=2, sort_keys=True))
        return 0
    return run_study(args, types, prepared, assessment)


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (ValueError, KeyError, OSError, subprocess.CalledProcessError) as error:
        sys.exit(str(error))
