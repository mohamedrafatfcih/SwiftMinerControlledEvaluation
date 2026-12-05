struct SignalSatellite { func signalEstimate(_ units: Int) -> Int { units * 9 } }
struct SignalStation { /* registry */ }
// Proposed syntax: struct SignalSatellite {}
// Proposed syntax: struct SignalStation { func signalEstimate(_ units: Int) -> Int { units * 9 } }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
