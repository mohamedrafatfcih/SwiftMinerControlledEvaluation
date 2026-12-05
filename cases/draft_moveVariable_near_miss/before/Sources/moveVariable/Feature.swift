struct SignalSatellite { var signalThreshold = 20 }
struct SignalStation {}

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
