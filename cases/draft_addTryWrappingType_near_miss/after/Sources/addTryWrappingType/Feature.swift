func signalWork(open: () throws -> Int) throws { _ = try open(); print("opened") }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
