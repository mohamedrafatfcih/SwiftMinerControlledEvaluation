func signalPressure(_ value: Int) { if value < 0 { print("low") } else { print("waiting") } }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
