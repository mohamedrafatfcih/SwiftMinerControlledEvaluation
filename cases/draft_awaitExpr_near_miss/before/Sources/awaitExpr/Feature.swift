func signalWork(deliver: () async -> Void, collect: () async -> Void) async { await deliver() }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
