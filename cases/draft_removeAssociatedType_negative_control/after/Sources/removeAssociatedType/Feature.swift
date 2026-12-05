protocol ArchiveSupplier { associatedtype Key: Hashable; associatedtype Payload }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
