func signalCommit(_ close: () -> Void) { print("saved"); close() }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
