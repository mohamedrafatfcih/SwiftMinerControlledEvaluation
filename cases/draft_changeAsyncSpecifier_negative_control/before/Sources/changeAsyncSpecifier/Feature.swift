func archiveDrive(_ work: () async -> Void) async { await work() }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
