protocol ArchiveSupplier { associatedtype Key: Hashable; associatedtype Payload }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
