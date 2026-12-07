# SwiftMiner controlled evaluation

The evaluated miner source matches SwiftMiner commit [8667253](https://github.com/mohamedrafatfcih/SwiftMiner/commit/8667253311697eb042091e3e17abd1151fee8e3e). The executable SHA-256 begins with `4d7817c`. The collection manifest records the checkout base `0420eaf` and the [detector patch](miner.patch). The saved patch is identical to the Git diff from that base to the evaluated commit.

The [evaluation report](latest-run.md) covers all 6,042 comparisons across 962 Swift cases. The [published scores](finalized-scores/report.json) use the saved predictions and the source evidence recorded in label commit `d07faec`.

The [scoring manifest](finalized-scores/evidence-corrections.json) records the label version and saved-output hashes. The [replay instructions](../../Experiments/RefactoringContext/README.md#verify-the-published-scores) show how to reproduce the scores from those outputs.

The [collection manifest](manifest.json), [comparison index](comparisons.jsonl), and [collector report](report.json) record the captured SwiftMiner outputs and collection metadata.
