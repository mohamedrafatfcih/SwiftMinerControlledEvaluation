# SwiftMiner evaluation cases

This Git repository holds the source pairs and review records for the independent controlled evaluation. The SwiftMiner checkout supplies the evaluation runner, scenario matrix, and labeling rubric.

Each directory under `cases/` is one case. Its `before/` and `after/` trees hold the actual Swift files, preserving their relative paths. A case can contain several Swift files so moves, renames, and cross-file edits retain their original structure. A snapshot with no source files has an empty list in the case manifest.

The `case.json` manifest records the case ID, type, scenario, family, relative file lists, and context placement. Context replacement fragments are stored as `contexts/<kind>/<placement>/old.swift` and `new.swift`. The runner applies those fragments to the designated Swift file for mixed-edit and context-only comparisons.

Review records in `reviews/` bind their labels to case hashes. Source edits require updated reviews before scoring. A few async-specifier cases are marked syntax-only.

From the SwiftMiner repository, audit this dataset with:

```sh
python3 Experiments/RefactoringContext/experiment.py audit --dataset ../SwiftMinerEvaluationCases
```
