protocol ArchiveEventBus { associatedtype Event: Equatable }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
