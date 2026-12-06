"""Collect miner output for a corpus and score only its adjudicated comparisons."""

import argparse
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import random
import shutil
import subprocess
import sys
import tempfile
import time


def git(repo, *args):
    return subprocess.check_output(["git", "-C", str(repo), *args], text=True).strip()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dataset", type=Path, required=True)
    parser.add_argument("--miner-repo", type=Path, required=True)
    parser.add_argument("--miner-sha256", required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--workers", type=int, default=4)
    parser.add_argument("--seed", type=int, default=20261205)
    args = parser.parse_args()
    args.dataset = args.dataset.resolve(strict=True)
    args.miner_repo = args.miner_repo.resolve(strict=True)
    args.output = args.output.resolve()
    runner = args.dataset / "Experiments" / "RefactoringContext"
    sys.path.insert(0, str(runner))
    import experiment as study

    miner = (args.miner_repo / ".build" / "release" / "swift-miner").resolve(strict=True)
    study.check(study.sha256(miner) == args.miner_sha256.lower(), "Miner executable differs from the pinned SHA-256")
    study.check(not git(args.dataset, "status", "--porcelain"), "Commit corpus inputs before starting")
    corpus_commit = git(args.dataset, "rev-parse", "HEAD")
    build = study.build_identity(miner, args.miner_repo)
    types, prepared, audit = study.load_study(args.dataset, args.miner_repo)
    draft_labels = study.record_set(args.dataset / "reviews" / "drafts", "case")
    source_pins = {}
    jobs = []
    for identifier, (case, conditions, reviewed) in prepared.items():
        draft = draft_labels.get(identifier)
        source_pins[identifier] = {
            "case_sha256": study.label_digest(case),
            "review": "adjudicated" if reviewed is not None else "draft" if draft else "unlabeled",
            "labels_sha256": study.label_digest(reviewed if reviewed is not None else draft),
        }
        for name, before, after in conditions:
            jobs.append((case, name, before, after, reviewed[name] if reviewed is not None else None))

    random.Random(args.seed).shuffle(jobs)
    args.output.mkdir(parents=True)
    raw = args.output / "raw"
    raw.mkdir()
    shutil.copyfile(Path(__file__), args.output / "collect.py")
    study.write_json(args.output / "case-pins.json", source_pins)
    study.write_json(args.output / "manifest.json", {
        "corpus_revision": corpus_commit, "dataset_sha256": study.label_digest(source_pins),
        "build": build, "runner_sha256": study.sha256(runner / "experiment.py"),
        "collector_sha256": study.sha256(args.output / "collect.py"),
        "seed": args.seed, "workers": args.workers, "planned_comparisons": len(jobs),
        "authored_cases": len(prepared), "adjudicated_cases": audit["reviewed_cases"],
        "draft_cases": audit["draft_labeled_cases"], "full_catalog_review_complete": audit["coverage_complete"],
        "scoring_scope": "adjudicated comparisons",
    })
    print(f"Started {len(jobs)} comparisons on {len(prepared)} cases with {args.workers} workers.", flush=True)
    wire = {definition["wire"]: name for name, definition in types.items()}

    def execute(job):
        index, (case, condition, before, after, labels) = job
        directory = raw / f"{index // 250:02d}"
        directory.mkdir(exist_ok=True)
        record = {"case": case["id"], "family": case["family"], "condition": condition, "target": case["target"],
                  "scenario": case["scenario"], "review": source_pins[case["id"]]["review"], "attempts": []}
        for attempt in (1, 2):
            prefix = directory / f"{index:05d}-{attempt}"
            with tempfile.TemporaryDirectory(prefix="swiftminer-corpus-run-") as temporary:
                command, predictions, failure = study.compare(miner, before, after, prefix, Path(temporary))
            record["attempts"].append({"command": command, "raw_prefix": prefix.relative_to(args.output).as_posix(),
                                       "failure": failure})
            if failure is None:
                break
        if failure is not None:
            record["failure"] = failure
            return record

        record["predictions"] = len(predictions)
        if labels is not None:
            try:
                record.update(study.score(labels, predictions, wire))
            except (ValueError, TypeError, KeyError) as error:
                record["failure"] = f"Scoring error: {error}"
                return record
            if condition.startswith("control/"):
                record["control_matches_labels"] = all(not fp and not fn for _, fp, fn in record["counts"].values())
            matches = {index for index, _ in record["matches"]}
            expected = [index for index, label in enumerate(labels)
                        if label["type"] == case["target"] and label["origin"] == "base"]
            matched = sum(index in matches for index in expected)
            record["base_target_counts"] = [matched, 0, len(expected) - matched]
        return record

    start = time.monotonic()
    records = []
    with (args.output / "comparisons.jsonl").open("w", encoding="utf-8") as index_file:
        with ThreadPoolExecutor(max_workers=args.workers) as pool:
            for index, result in enumerate(pool.map(execute, enumerate(jobs)), start=1):
                records.append(result)
                index_file.write(json.dumps(result, sort_keys=True) + "\n")
                if index % 250 == 0 or index == len(jobs):
                    index_file.flush()
                    print(f"Completed {index}/{len(jobs)} comparisons ({time.monotonic() - start:.0f}s).", flush=True)

    study.check(study.sha256(miner) == build["executable_sha256"], "Miner executable changed during the run")
    successes = [item for item in records if "predictions" in item]
    scored = [item for item in records if "counts" in item]
    groups = defaultdict(Counter)
    for record in records:
        groups[record["review"]]["comparisons"] += 1
        groups[record["review"]]["completed"] += "predictions" in record
        groups[record["review"]]["detections"] += record.get("predictions", 0)
        groups[record["review"]]["scored"] += "counts" in record
    failed_controls = [item for item in scored if item.get("control_matches_labels") is False]
    failures = [item for item in records if "failure" in item]
    scored_targets = sorted({entry["target"] for entry in scored})
    metrics = study.report_scores(scored, types, args.seed)
    score_fields = {"case", "condition", "counts", "base_target_counts", "control_matches_labels"}
    normalized = [{key: value for key, value in record.items() if key in score_fields}
                  for record in sorted(scored, key=lambda entry: (entry["case"], entry["condition"]))]
    report = {
        "build_revision": build["revision"], "corpus_revision": corpus_commit,
        "cases": len(prepared), "planned_comparisons": len(jobs), "completed_comparisons": len(successes),
        "scored_comparisons": len(scored), "scored_target_types": scored_targets,
        "retried_comparisons": sum(len(item["attempts"]) > 1 for item in records),
        "failures": [{"case": item["case"], "condition": item["condition"], "error": item["failure"]}
                     for item in failures],
        "context_control_discrepancies": [{"case": item["case"], "condition": item["condition"]}
                                          for item in failed_controls],
        "by_review_status": dict(groups), "scores_sha256": study.label_digest(normalized),
        "adjudicated_metrics": metrics,
    }
    study.write_json(args.output / "report.json", report)

    def percent(value):
        return "Undefined" if value is None else f"{value:.1%}"

    lines = [
        "# SwiftMiner corpus evaluation",
        "",
        f"SwiftMiner revision {build['revision'][:7]} completed {len(successes):,} of {len(jobs):,} comparisons "
        f"across {len(prepared):,} cases. The corpus revision was {corpus_commit[:7]}.",
        "",
        f"Scoring covers {len(scored):,} comparisons with adjudicated labels. Raw outputs are included for the "
        "other comparisons. Those outputs do not contribute to precision or recall.",
        "",
        "## Isolated comparisons with adjudicated labels",
        "",
        "| Refactoring type | TP | FP | FN | Precision | Recall |",
        "| --- | ---: | ---: | ---: | ---: | ---: |",
    ]
    if "isolated" in metrics:
        for name in ("overall", *scored_targets):
            item = metrics["isolated"][name]
            lines.append(f"| {name} | {item['tp']} | {item['fp']} | {item['fn']} | "
                         f"{percent(item['precision'])} | {percent(item['recall'])} |")
    lines.extend([
        "",
        f"Recorded {len(failures)} execution or scoring failures and "
        f"{len(failed_controls)} discrepancies on scored context-only controls.",
        "",
        "See [report.json](report.json) for the paired context results and [comparisons.jsonl](comparisons.jsonl) "
        "for per-comparison outputs. The results describe the adjudicated synthetic cases.",
    ])
    (args.output / "README.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Finished. {len(successes)} completed, {len(scored)} scored, {len(failures)} failures.", flush=True)
    return bool(failures)


if __name__ == "__main__":
    sys.exit(main())
