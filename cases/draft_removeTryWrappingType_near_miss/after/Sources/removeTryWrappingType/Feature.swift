func signalWork(open: () throws -> Int) throws { _ = try? open(); print("opened") }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
