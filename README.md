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

Source review covers all 962 cases and 6,042 comparisons across the 1,120 required scenario cells.

The 38 initial cases retain their original review records. The additional cases have separate source reviews in `reviews/first/` and `reviews/second/` and reconciled scoring labels in `reviews/adjudicated/`. The new records are named `source-review-round-1.json` in each directory. The comparison labels were prepared from the Swift source and rubric while detector output was withheld. Each isolated, mixed, and context-only comparison has an explicit event list, including an empty list for event-free controls.

Adjudicated events use the canonical event type and the exact encoded fields needed to match its before and after entities. The reconciled records explain any differences between the two reviews. The case hash ties every record to the exact Swift snapshots and context fragments reviewed.

The original annotations for the 924 additional cases remain in `reviews/drafts/<id>.json`. Their evidence uses Swift paths and zero-based UTF-8 byte spans with an exclusive end. The runner uses adjudicated labels for scoring and reports current coverage through `audit`.
