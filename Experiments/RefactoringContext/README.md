# Independent controlled evaluation of SwiftMiner

We intentionally designed Swift before-and-after cases to test how accurately SwiftMiner detects each supported type. For each comparison, we established the expected changes from the Swift source and the evaluation rubric. We compared those expected changes with the miner’s predictions to measure precision and recall and to see how unrelated edits affect detection. The only inputs from the existing miner are its canonical 160 type identifiers, output field definitions, and the public `swift-miner directories` command. Earlier fixtures, evaluations, labels, scoring programs, and results are outside the study.

This repository contains the corpus for all 1,120 scenario cells across the 160 canonical types. The audit reports authored coverage and reviewed coverage separately. The runner requires reviewed coverage of all applicable scenarios before the full-catalog run.

## Coverage and sampling

Each row in [the matrix](matrix.tsv) represents one of SwiftMiner's 160 canonical refactoring types. A cell marked `required` means the corpus must cover that scenario. The [event definitions](rubric.txt) describe the expected edits.

| Scenario | What it tests |
| --- | --- |
| `clear_positive` | Can SwiftMiner find a straightforward example of the change? |
| `realistic_variant` | Can it find the same kind of change in a more realistic Swift example? |
| `ambiguous_candidates` | Can it identify the right code element when several look similar? |
| `multiple_instances` | Can it find every occurrence of the same change in one comparison? |
| `near_miss` | Can it avoid reporting the target refactoring when the code only resembles it? A different supported edit can still be expected. |
| `negative_control` | Can it stay quiet when there are no expected changes, such as after a comment-only edit? |
| `mixed_edits` | Can it still find the main change when an unrelated edit is present? |

The seven scenarios across 160 types give **1,120 required coverage cells**. The last two columns, `same_file_context` and `different_file_context`, specify where an unrelated edit can be placed. Same-file context is inapplicable to `addFile` and `removeFile` because the target file exists in only one snapshot.

The four positive `changeAsyncSpecifier` cases use `async` → `reasync`. SwiftMiner's bundled parser accepts both spellings. The installed compiler rejects `reasync`, so these cases are marked syntax-only. Separate types cover adding and removing `async`.

Two positives and two near misses provide a basic check. Detecting two out of two positives has observed recall of 100% and a 95% Wilson interval of approximately 34% to 100% for independent observations. Use about 100 independent observations per metric as a starting point for a 95% interval with a 0.10 half-width. Build the corpus around that target and spread cases across applicable cells. Label support is known in advance for recall. Prediction support for precision can be measured after the run. Assign the same family ID to cases derived from a shared template or source example. Give genuinely different cases separate families. The audit reports the number of positive families per type and flags shortfalls. [ACM SIGSOFT Benchmarking Standard](https://www2.sigsoft.org/EmpiricalStandards/docs/standards#benchmarking-of-software-systems) · [NIST guidance on proportion intervals](https://www.itl.nist.gov/div898/handbook/prc/section2/prc241.htm)

### How the counts are calculated

**160 refactoring types** is the number of canonical types in SwiftMiner's catalog. Each type has at least one Swift case for each of the first six scenarios. The `fileRename` type has two extra cases, one realistic variant and one near miss. The mixed scenario uses these same cases with an unrelated edit.

**Swift cases = (160 × 6) + 2 = 962.**

Each Swift case gives one comparison with the main edit alone. Each assigned unrelated edit gives two more comparisons. One combines it with the main edit, and one tests the unrelated edit by itself.

| Assigned unrelated edit | Count |
| --- | ---: |
| Ordinary edit in another file | 640 |
| Refactoring in another file | 640 |
| Ordinary edit in the same file | 630 |
| Refactoring in the same file | 630 |
| **Total** | **2,540** |

**Comparisons = 962 + (2,540 × 2) = 6,042.** A case with two assigned unrelated edits contributes five comparisons. [Results by comparison condition](../../results/call-detection-4d7817c/latest-run.md#results-by-comparison-condition)


### Cases and context

Keep cases at the evaluation repository root. Each case has a directory at `cases/<id>/`. Put actual Swift files under its `before/` and `after/` directories, preserving their relative paths. A snapshot can contain several Swift files. An empty file list represents an empty snapshot.

The case directory's `case.json` holds these fields.

| Field | Value |
| --- | --- |
| `id`, `family` | Unique case ID and independent source family ID |
| `target`, `scenario` | Canonical type and a matrix scenario other than `mixed_edits` |
| `files` | Relative Swift path lists for the isolated `before` and `after` snapshots |
| `contexts` | Context edits with `kind`, `placement`, and `path`, plus `before_path` for a same-file edit that follows a file rename |
| `syntax_note` | Compiler compatibility information for a syntax-only case, when applicable |

Store context fragments under `contexts/<kind>/<placement>/old.swift` and `new.swift`. Use `ordinary` for an event-free edit and `refactoring` for a supported event. Place each unrelated edit in the `same_file` or a `different_file` from the target. A context edits exactly one unique fragment present in both snapshots. The mixed comparison starts from the same before snapshot and changes that fragment only in the isolated after snapshot. The context-only comparison applies that change to the before snapshot. Review both. Choose unrelated edits across distinct syntax and placement, including call-argument changes, enum-case renames, and imports. The first two cover a function body and a declaration and have straightforward entity evidence. Balance all applicable context combinations within target type and positive or negative polarity. Use distinct declarations and edit fragments so both edits can be identified independently in the mixed input.

Cases share a statistical family when derived from the same transformation. Some near misses preserve the old declaration and put the proposed Swift syntax in a comment to exercise lexical lookalikes. Verify case applicability and labels before scoring. The audit reports how many independent families support the sample-size target.

### Expected changes and scoring labels

We designed each case around a specific scenario. Its before-and-after Swift files establish the expected changes, including any separate changes in the same comparison. We finalized those expectations before scoring. The complete scoring labels are in [`reviews/labels/`](../../reviews/labels/).

Each label record contains `case`, `case_sha256`, and `conditions`. Compute the case hash with `experiment.label_digest(experiment.load_case(case_directory))`. Each condition lists its expected events, with an empty array for an event-free comparison. For a context declared as `refactoring/different_file`, the condition names are `isolated`, `mixed/refactoring/different_file`, and `control/refactoring/different_file`.

Each labeled event has a canonical `type`, an `origin` of `base` or `context`, and `evidence` mapping JSON pointers to values in the event's CLI encoding. An enum case without associated values is identified by its key and an empty JSON object. Use an instance-identifying path, declaration name or source position, and evidence on both sides for surviving entities. For pure additions or removals, use the side where the entity exists. A file rename has `/old_file` and `/current_file`. A grouped event identifies the group and its members. For a list of member names, supply the entire list of strings, which is matched regardless of order.

Count each recognized edit once per affected entity. A declaration wholly introduced, removed, or relocated with its enclosing file or declaration is part of that enclosing event when it has no separate edit. For surviving entities, label every distinct observable edit, including co-occurring edits whose types differ from the case target. Use the written rubric and the source delta to resolve event identity. Read the production encoder for the representation of an entity. Document decisions about overlapping expected events before scoring. If a label cannot be encoded unambiguously with available evidence, resolve the rubric or corpus case before freezing it.

## Run and verify

The published evaluation used SwiftMiner source commit [8667253](https://github.com/mohamedrafatfcih/SwiftMiner/commit/8667253311697eb042091e3e17abd1151fee8e3e) and executable build `4d7817c`.

Run these commands from the evaluation repository root on macOS with SwiftPM and Python 3.11 or newer. The runner defaults to this corpus and the sibling `SwiftMiner` checkout. For a different miner checkout, pass `--miner-repo /path/to/SwiftMiner` before the subcommand. To select another corpus, pass `--dataset` after `audit` or `run`.

```sh
git -C ../SwiftMiner checkout --detach 8667253311697eb042091e3e17abd1151fee8e3e
python3 Experiments/RefactoringContext/experiment.py audit
python3 -B -m unittest discover -s Experiments/RefactoringContext -p 'test_*.py'
swift build --package-path ../SwiftMiner -c release --product swift-miner
shasum -a 256 ../SwiftMiner/.build/release/swift-miner
python3 Experiments/RefactoringContext/experiment.py run \
  --miner ../SwiftMiner/.build/release/swift-miner --miner-sha256 PINNED_SHA256 \
  --output results/refactoring-context-run
```

Use the executable built from the selected SwiftMiner checkout. Replace `PINNED_SHA256` with the build's recorded hash. The executable hash, current source digest and Git revision, Swift version, seed, frozen cases, reconciled labels, review-file hashes, commands, and raw streams are saved with the run. Rerun into a new output directory using the same build, seed, and inputs. Compare `build`, `seed`, `dataset_sha256`, and `study_sha256` in the manifests and `scores_sha256` in the reports. Failures appear in the per-comparison records and produce a nonzero runner exit. A context-only detection error is reported as a finding, even when the command succeeds.

Append `--target changeAsyncSpecifier` to measure recall on only the reviewed cases for that canonical type. The runner requires every case for that target to be reviewed and its matrix and context coverage to be complete. The manifest and report identify the target. Interpret the resulting metrics for that subset.

Each expected event and prediction can match at most once. The report shows raw TP, FP, and FN counts and precision and recall by type and pooled across events. Precision uses all predictions. Recall uses all labeled events. For zero denominators, the Markdown report displays 0.00%† by convention and the machine-readable scores use `null`. Isolated estimates use a Wilson interval when each family contributes at most one observation. Other estimates use 1,000 case-family bootstrap replicates. Mixed comparisons resample the isolated and mixed results together, and the paired report includes a separate recall analysis for the designated target edit. An interval with too few defined bootstrap draws or zero observed bootstrap variation is reported as unavailable. The half-width check is descriptive for the sampled synthetic corpus. Precision depends on its mix of positives, near misses, and ordinary changes.

A complete study requires reviewed coverage across the matrix, traceable results for every comparison, and reproduced score hashes. Report any sample-size shortfalls alongside the per-type results.

### Verify the published scores

Use SwiftMiner source commit [8667253](https://github.com/mohamedrafatfcih/SwiftMiner/commit/8667253311697eb042091e3e17abd1151fee8e3e) for the catalog and check out the scoring labels at the specified corpus commit. The replay validates the source snapshots, label pins, and saved output hashes.

```sh
git worktree add --detach ../SwiftMinerEvaluationPinned d07faec1c3764aa28b399641cec54a9b2d4b4f98
python3 -B results/call-detection-4d7817c/finalized-scores/rescore.py \
  --dataset ../SwiftMinerEvaluationPinned --miner-repo ../SwiftMiner \
  --run results/call-detection-4d7817c --output results/verification \
  --corrections results/call-detection-4d7817c/finalized-scores/evidence-corrections.json
```

Compare `scores_sha256` in `results/verification/report.json` with the value in the [published machine-readable scores](../../results/call-detection-4d7817c/finalized-scores/report.json).
