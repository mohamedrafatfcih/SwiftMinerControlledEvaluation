"""Apply finalized labels to the saved outputs of one SwiftMiner run."""
import argparse
from collections import defaultdict
import hashlib
import json
from pathlib import Path
import random
import subprocess
import sys


def revision(path):
    return subprocess.check_output(["git", "-C", str(path), "rev-parse", "HEAD"], text=True).strip()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dataset", type=Path, required=True)
    parser.add_argument("--miner-repo", type=Path, required=True)
    parser.add_argument("--run", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--corrections", type=Path, help="Pinned evidence corrections for saved-output scoring")
    args = parser.parse_args()
    sys.path.insert(0, str(args.dataset / "Experiments" / "RefactoringContext"))
    import experiment as study

    manifest = study.read_json(args.run / "manifest.json")
    pins = study.read_json(args.run / "case-pins.json")
    corrections = study.read_json(args.corrections) if args.corrections else None
    corpus_revision = revision(args.dataset)
    scorer_hash = study.sha256(Path(study.__file__))
    index_hash = study.sha256(args.run / "comparisons.jsonl")
    study.check(study.label_digest(pins) == manifest["dataset_sha256"], "Saved case pins differ from manifest")
    expected_scorer = corrections["scorer_sha256"] if corrections else manifest["runner_sha256"]
    study.check(scorer_hash == expected_scorer, "Unexpected scorer version")
    types, cases, audit = study.load_study(args.dataset, args.miner_repo)
    study.check(audit["coverage_complete"] and cases.keys() == pins.keys(), "Run and reviewed corpus differ")
    label_hash = study.label_digest({identifier: item[2] for identifier, item in cases.items()})
    changed_cases = set()
    if corrections:
        study.check(corpus_revision == corrections["label_corpus_revision"], "Unexpected corrected corpus revision")
        study.check(label_hash == corrections["reviewed_labels_sha256"], "Corrected labels differ from the pin")
        study.check(index_hash == corrections["source_index_sha256"], "Saved comparison index differs from the pin")
        changed_cases = set(corrections["affected_cases"])
    wire = {definition["wire"]: name for name, definition in types.items()}
    jobs = []
    verified_changed_cases = set()
    for identifier, (case, conditions, labels) in cases.items():
        study.check(study.label_digest(case) == pins[identifier]["case_sha256"], f"Source changed for {identifier}")
        if pins[identifier]["review"] == "adjudicated":
            if study.label_digest(labels) != pins[identifier]["labels_sha256"]:
                verified_changed_cases.add(identifier)
        jobs.extend((identifier, condition) for condition, _, _ in conditions)
    study.check(verified_changed_cases == changed_cases, "Label changes differ from the documented corrections")
    random.Random(manifest["seed"]).shuffle(jobs)

    records = []
    raw_hashes = {}
    retries = 0
    with (args.run / "comparisons.jsonl").open(encoding="utf-8") as index:
        for number, ((identifier, condition), line) in enumerate(zip(jobs, index, strict=True)):
            record = json.loads(line)
            case, _, labels = cases[identifier]
            study.check((record["case"], record["condition"]) == (identifier, condition)
                        and all(record[key] == case[key] for key in ("family", "target", "scenario")),
                        f"Saved job order or metadata differs for {identifier}/{condition}")
            attempt = record["attempts"][-1]
            study.check("failure" not in record and attempt["failure"] is None, f"Run failed for {identifier}/{condition}")
            retries += len(record["attempts"]) > 1
            prefix = f"raw/{number // 250:02d}/{number:05d}-{len(record['attempts'])}"
            study.check(attempt["raw_prefix"] == prefix, "Saved output index points to a different job")
            raw = (args.run / prefix).with_suffix(".stdout").read_bytes()
            output = json.loads(raw)
            study.check([output["before"], output["after"]] == attempt["command"][2:4], "Output paths disagree with the recorded command")
            predictions = output["refactorings"]
            study.check(len(predictions) == record["predictions"], f"Prediction count differs for {identifier}/{condition}")
            raw_hashes[prefix] = hashlib.sha256(raw).hexdigest()
            expected = labels[condition]
            score = study.score(expected, predictions, wire)
            if "counts" in record and identifier not in changed_cases:
                study.check(score["counts"] == record["counts"], f"Saved counts differ for {identifier}/{condition}")
            matched_labels = {label for label, _ in score["matches"]}
            matched_predictions = {prediction for _, prediction in score["matches"]}
            targets = {i for i, event in enumerate(expected)
                       if event["type"] == case["target"] and event["origin"] == "base"}
            records.append({
                "case": identifier, "condition": condition, "family": case["family"], "target": case["target"],
                "raw_prefix": prefix, "predictions": len(predictions), "expected": len(expected), **score,
                "base_target_counts": [len(targets & matched_labels), 0, len(targets - matched_labels)],
                "unmatched_labels": [i for i in range(len(expected)) if i not in matched_labels],
                "unmatched_predictions": [i for i in range(len(predictions)) if i not in matched_predictions],
            })
    study.check(len(records) == len(jobs) == manifest["planned_comparisons"], "Missing comparisons")
    stdout_hash = study.label_digest(raw_hashes)
    if corrections:
        study.check(stdout_hash == corrections["stdout_set_sha256"], "Saved predictions differ from the pin")
    records.sort(key=lambda item: (item["case"], item["condition"]))

    families = defaultdict(lambda: defaultdict(lambda: study.ZERO))
    conditions = defaultdict(lambda: defaultdict(lambda: study.ZERO))
    comparison_counts = defaultdict(int)
    for record in records:
        condition = record["condition"]
        comparison_counts[condition] += 1
        for kind, counts in record["counts"].items():
            conditions[condition][kind] = study.add_counts(conditions[condition][kind], counts)
            for name in ("overall", kind):
                family = record["family"]
                families[name][family] = study.add_counts(families[name][family], counts)
    seed = manifest["seed"]
    pooled = {kind: study.summarize([(counts,) for counts in families[kind].values()], seed)
              for kind in ("overall", *types)}
    for metric in pooled.values():
        for name in ("precision", "recall"):
            bounds = metric[name + "_interval_95"]
            metric[name + "_interval_95_half_width"] = (bounds[1] - bounds[0]) / 2 if bounds else None
    total = pooled["overall"]
    study.check(total["tp"] + total["fp"] == sum(row["predictions"] for row in records), "Prediction counts do not reconcile")
    study.check(total["tp"] + total["fn"] == sum(row["expected"] for row in records), "Label counts do not reconcile")
    by_condition = {}
    for name in sorted(comparison_counts):
        counts = [sum(parts) for parts in zip(*conditions[name].values())] if conditions[name] else study.ZERO
        by_condition[name] = {"comparisons": comparison_counts[name], **study.metric_counts(counts)}
    mismatched_controls = [
        {"case": row["case"], "condition": row["condition"]}
        for row in records if row["condition"].startswith("control/")
        and (row["unmatched_labels"] or row["unmatched_predictions"])
    ]
    provenance = {
        "build": manifest["build"], "run_corpus_revision": manifest["corpus_revision"],
        "label_corpus_revision": corpus_revision, "run_case_pins_sha256": manifest["dataset_sha256"],
        "reviewed_labels_sha256": label_hash,
        "source_index_sha256": index_hash, "stdout_set_sha256": stdout_hash,
        "scorer_sha256": scorer_hash, "replay_script_sha256": study.sha256(Path(__file__)), "seed": seed,
    }
    if corrections:
        provenance["evidence_corrections_sha256"] = study.sha256(args.corrections)
    report = {
        "provenance": provenance, "cases": len(cases), "types": len(types), "scored_comparisons": len(records),
        "reviewed_scenario_cells": audit["reviewed_cells"], "execution_failures": 0, "scoring_failures": 0,
        "retried_comparisons": retries, "context_control_discrepancies": mismatched_controls,
        "scores_sha256": study.label_digest(records), "pooled": pooled,
        "by_condition": by_condition, "isolated_and_paired": study.report_scores(records, types, seed),
        "catalog": types, "design_audit_by_type": audit["by_type"],
    }
    args.output.mkdir(parents=True)
    study.write_json(args.output / "report.json", report)
    with (args.output / "scores.jsonl").open("w", encoding="utf-8") as stream:
        for record in records:
            stream.write(json.dumps(record, sort_keys=True) + "\n")
    print(json.dumps(total, sort_keys=True))
    print(len(records), "comparisons scored; score hash", report["scores_sha256"])


if __name__ == "__main__":
    main()
