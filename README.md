# SwiftMiner controlled evaluation

We designed 962 Swift before-and-after cases to measure how accurately SwiftMiner detects changes across its 160 refactoring types. We defined the expected changes from the Swift source and the evaluation rubric, then compared them with SwiftMiner’s predictions to calculate precision and recall. The [experiment runner and protocol](Experiments/RefactoringContext/README.md) explain how we tested the main edit both on its own and alongside unrelated changes.

Each directory under `cases/` is one case. Its `before/` and `after/` trees hold the actual Swift files, preserving their relative paths. A case can contain several Swift files so moves, renames, and cross-file edits retain their original structure. A snapshot with no source files has an empty list in the case manifest.

The `case.json` manifest records the case ID, type, scenario, family, relative file lists, and context placement. Context replacement fragments are stored as `contexts/<kind>/<placement>/old.swift` and `new.swift`. The runner applies those fragments to the designated Swift file for mixed-edit and context-only comparisons.

The scoring labels in `reviews/` bind each case to its exact Swift inputs. Source edits require updated labels before scoring. A few async-specifier cases are marked syntax-only.

With both repositories checked out side by side, audit the dataset from this repository root:

```sh
python3 Experiments/RefactoringContext/experiment.py audit
```

## Evaluation results

The controlled evaluation covered **962 Swift cases** and **6,042 comparisons** across 160 refactoring types. The executable built from SwiftMiner source commit [8667253](https://github.com/mohamedrafatfcih/SwiftMiner/commit/8667253311697eb042091e3e17abd1151fee8e3e) (build `4d7817c`) achieved **80.64% precision** and **95.16% recall** across all conditions.

[See how cases and comparisons are counted](Experiments/RefactoringContext/README.md#how-the-counts-are-calculated).

[Read the evaluation report](results/call-detection-4d7817c/latest-run.md) or open the [machine-readable scores](results/call-detection-4d7817c/finalized-scores/report.json). The evaluation includes its manifest, saved predictions, per-comparison scores, and the detector patch.

## Expected changes

We defined the expected changes for all **962 Swift cases** before scoring the controlled evaluation. The labels cover **6,042 comparisons** across **1,120 required scenario cells**. Each comparison lists the expected refactoring types and the affected Swift entities. A comparison with no expected changes has an empty list.

The [scoring labels](reviews/labels/) identify the source evidence for each expected change. The runner checks that each label matches the exact case version and compares SwiftMiner’s predictions with the expected changes to calculate precision and recall. The `audit` command verifies label coverage.
