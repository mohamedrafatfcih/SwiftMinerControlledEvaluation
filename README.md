# SwiftMiner evaluation cases

This Git repository holds the source pairs, review records, and [experiment runner and protocol](Experiments/RefactoringContext/README.md) for the independent controlled evaluation. The SwiftMiner checkout supplies the canonical refactoring catalog and the miner executable.

Each directory under `cases/` is one case. Its `before/` and `after/` trees hold the actual Swift files, preserving their relative paths. A case can contain several Swift files so moves, renames, and cross-file edits retain their original structure. A snapshot with no source files has an empty list in the case manifest.

The `case.json` manifest records the case ID, type, scenario, family, relative file lists, and context placement. Context replacement fragments are stored as `contexts/<kind>/<placement>/old.swift` and `new.swift`. The runner applies those fragments to the designated Swift file for mixed-edit and context-only comparisons.

Review records in `reviews/` bind their labels to case hashes. Source edits require updated reviews before scoring. A few async-specifier cases are marked syntax-only.

With both repositories checked out side by side, audit the dataset from this repository root:

```sh
python3 Experiments/RefactoringContext/experiment.py audit
```

## Labels

The 38 adjudicated cases retain their original records in `reviews/adjudicated/`. Each of the other 924 cases has a source-anchored label file at `reviews/drafts/<id>.json`. These drafts record the intended target events and other identified events for each isolated, mixed, and context-only comparison. Each condition has an explicit event list, including an empty list for event-free controls.

Each event links to an `evidence` entry containing before or after spans. Spans use a Swift path and zero-based UTF-8 byte offsets with an exclusive end. Several related event labels can share a changed source region. The labels carry the case hash so a source edit can be detected before review.

Draft labels still need full condition-level review and detector evidence mapping before official scoring. The runner's audit counts current drafts and adjudicated reviews separately.
