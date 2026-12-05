func archiveWork(_ shouldLog: Bool) { print(6) }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
