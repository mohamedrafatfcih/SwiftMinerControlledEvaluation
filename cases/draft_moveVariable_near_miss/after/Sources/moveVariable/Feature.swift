struct SignalSatellite { var signalThreshold = 20 }
struct SignalStation { /* registry */ }
// Proposed syntax: struct SignalSatellite {}
// Proposed syntax: struct SignalStation { var signalThreshold = 20 }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
