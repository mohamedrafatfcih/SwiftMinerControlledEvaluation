# SwiftMiner controlled evaluation

We designed 962 Swift before-and-after cases to measure how accurately SwiftMiner detects changes across its 160 refactoring types. We defined the expected changes from the Swift source and the evaluation rubric, then compared them with SwiftMiner’s predictions to calculate precision and recall. The [experiment runner and protocol](Experiments/RefactoringContext/README.md) explain how we tested the main edit both on its own and alongside unrelated changes.

Each directory under `cases/` is one case. Its `before/` and `after/` trees hold the actual Swift files, preserving their relative paths. A case can contain several Swift files so moves, renames, and cross-file edits retain their original structure. A snapshot with no source files has an empty list in the case manifest.

The `case.json` manifest records the case ID, type, scenario, family, relative file lists, and context placement. Context replacement fragments are stored as `contexts/<kind>/<placement>/old.swift` and `new.swift`. The runner applies those fragments to the designated Swift file for mixed-edit and context-only comparisons.

Review records in `reviews/` bind their labels to case hashes. Source edits require updated reviews before scoring. A few async-specifier cases are marked syntax-only.

With both repositories checked out side by side, audit the dataset from this repository root:

```sh
python3 Experiments/RefactoringContext/experiment.py audit
```

## Evaluation results

The controlled evaluation covered **962 Swift cases** and **6,042 comparisons** across 160 refactoring types. SwiftMiner build `4d7817c` achieved **79.55% precision** and **93.88% recall** across all conditions.

[Read the evaluation report](results/call-detection-4d7817c/latest-run.md) or open the [machine-readable scores](results/call-detection-4d7817c/finalized-scores/report.json). The evaluation includes its manifest, saved predictions, per-comparison scores, and the detector patch.

## Labels

Source review covers all 962 cases and 6,042 comparisons across the 1,120 required scenario cells.

The 38 initial cases retain their original review records. The additional cases have separate source reviews in `reviews/first/` and `reviews/second/` and reconciled scoring labels in `reviews/adjudicated/`. The new records are named `source-review-round-1.json` in each directory. The comparison labels were prepared from the Swift source and rubric while detector output was withheld. Each isolated, mixed, and context-only comparison has an explicit event list, including an empty list for event-free controls.

Adjudicated events use the canonical event type and the exact encoded fields needed to match its before and after entities. The reconciled records explain any differences between the two reviews. The case hash ties every record to the exact Swift snapshots and context fragments reviewed.

The original annotations for the 924 additional cases remain in `reviews/drafts/<id>.json`. Their evidence uses Swift paths and zero-based UTF-8 byte spans with an exclusive end. The runner uses adjudicated labels for scoring and reports current coverage through `audit`.
