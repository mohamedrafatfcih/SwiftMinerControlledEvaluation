func signalWork(open: () throws -> Int) { _ = try? open() }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
