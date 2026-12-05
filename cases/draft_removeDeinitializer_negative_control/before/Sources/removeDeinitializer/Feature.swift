final class ArchiveLease { var archiveRemaining = 2; deinit { print(archiveRemaining) } }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
