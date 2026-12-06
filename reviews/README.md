# Scoring labels

The [label files](labels/) cover all **962 Swift cases**, **6,042 comparisons**, and **160 refactoring types**. Open the file named for the case's target refactoring type and find the entry for its case ID.

Each entry has the case ID, the SHA-256 hash of the exact Swift snapshots and context fragments, and the expected events for every comparison. An empty event list means no detections are expected. The runner matches predictions against the canonical type and source evidence for each event.

For the results and the protocol, see the [controlled evaluation](../README.md).
