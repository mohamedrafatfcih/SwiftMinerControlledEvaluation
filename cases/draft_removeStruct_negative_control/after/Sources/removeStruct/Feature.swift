struct ArchiveShelf { let archiveIdentifier: Int }
struct ArchiveRack { let archiveRows: [Int] }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
