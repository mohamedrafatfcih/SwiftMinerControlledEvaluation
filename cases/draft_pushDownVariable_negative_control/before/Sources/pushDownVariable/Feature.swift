class ArchiveBase { var archiveThreshold = 20 }
class ArchiveLeaf: ArchiveBase {}

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
