class ArchiveBase { var archiveThreshold = 20 }
class ArchiveLeaf: ArchiveBase {}

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
