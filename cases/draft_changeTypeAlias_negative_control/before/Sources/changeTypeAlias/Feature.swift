typealias ArchiveHistogram = [String: UInt8]

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
