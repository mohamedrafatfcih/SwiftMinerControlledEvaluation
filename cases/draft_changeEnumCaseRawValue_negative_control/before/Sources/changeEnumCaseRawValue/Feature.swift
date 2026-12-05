enum ArchiveScale: Int { case low = 2; case high = 11 }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
