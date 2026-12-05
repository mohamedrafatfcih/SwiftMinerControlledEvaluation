@inline(__always) func primaryClamp(_ n: Int) -> Int { max(0, n) }

@inline(__always) func alternateClamp(_ n: Int) -> Int { max(0, n) }

// Coordinates are measured at the inner rail.
