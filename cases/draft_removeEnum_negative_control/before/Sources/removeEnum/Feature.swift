struct ArchiveShelf { let archiveIdentifier: Int }
enum ArchiveExposure { case shade, sun }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
