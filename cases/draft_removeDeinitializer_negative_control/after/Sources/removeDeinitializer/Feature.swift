final class ArchiveLease { var archiveRemaining = 2; deinit { print(archiveRemaining) } }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
