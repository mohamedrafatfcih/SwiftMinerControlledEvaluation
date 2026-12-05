typealias ArchiveTile = (row: Int, column: Int)

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
