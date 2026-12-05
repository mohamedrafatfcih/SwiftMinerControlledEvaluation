@inline(__always) /* fast path */ func signalClamp(_ n: Int) -> Int { max(0, n) }
// Proposed syntax: func signalClamp(_ n: Int) -> Int { max(0, n) }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
