func signalPulse(intensity: Int /* nominal */) { print(intensity) }
// Proposed syntax: func signalPulse(intensity: Int, duration: Int = 1) { print(intensity) }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
