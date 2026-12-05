func archiveWork(_ first: any Error, _ second: any Error) throws { throw first }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
