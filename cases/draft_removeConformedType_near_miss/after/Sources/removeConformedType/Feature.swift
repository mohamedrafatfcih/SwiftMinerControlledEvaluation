struct SignalGauge: Equatable, Hashable { let signalLevel: Int /* reading */ }
// Proposed syntax: struct SignalGauge: Equatable { let signalLevel: Int }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
