protocol ArchiveCatalog { func archiveFind(_ key: String) -> Int? }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
