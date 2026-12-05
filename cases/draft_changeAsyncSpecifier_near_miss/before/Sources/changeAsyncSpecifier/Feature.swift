func signalDrive(_ work: () async -> Void) async { await work() }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
