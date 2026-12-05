func archiveWork(open: () throws -> Int) throws { _ = try? open() }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
