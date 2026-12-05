func archiveWork(_ first: any Error, _ second: any Error) throws { throw first }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
