func archiveWork(_ a: Int, _ b: Int, _ c: Int) -> Int { return a + b }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
