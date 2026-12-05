func archiveCommit(_ close: () -> Void) { print("saved"); close() }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
