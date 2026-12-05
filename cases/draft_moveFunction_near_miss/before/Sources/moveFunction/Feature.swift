struct SignalSatellite { func signalEstimate(_ units: Int) -> Int { units * 9 } }
struct SignalStation {}

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
