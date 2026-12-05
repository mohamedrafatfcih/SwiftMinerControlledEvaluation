func signalMark<T: Equatable /* stable */>(_ value: T) { print(value) }
// Proposed syntax: func signalMark<T: Hashable>(_ value: T) { print(value) }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
