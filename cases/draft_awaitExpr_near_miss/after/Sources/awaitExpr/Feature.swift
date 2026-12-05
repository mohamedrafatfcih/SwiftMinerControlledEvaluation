func signalWork(deliver: () async -> Void, collect: () async -> Void) async { await deliver(); print("queued") }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
