protocol ArchiveCatalog { func archiveFind(_ key: String) -> Int? }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
