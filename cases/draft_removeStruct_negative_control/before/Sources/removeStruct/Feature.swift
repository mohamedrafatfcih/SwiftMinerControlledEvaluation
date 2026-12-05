struct ArchiveShelf { let archiveIdentifier: Int }
struct ArchiveRack { let archiveRows: [Int] }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
