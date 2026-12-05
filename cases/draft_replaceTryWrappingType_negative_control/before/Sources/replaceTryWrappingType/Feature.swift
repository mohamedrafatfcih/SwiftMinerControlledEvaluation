func archiveWork(open: () throws -> Int) { _ = try? open() }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
