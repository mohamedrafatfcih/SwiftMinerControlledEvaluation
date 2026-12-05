struct ArchiveShelf { let archiveIdentifier: Int }
final class ArchiveDrum { var archiveLitres = 7 }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
