struct ArchiveShelf { let archiveIdentifier: Int }
enum ArchiveExposure { case shade, sun }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
