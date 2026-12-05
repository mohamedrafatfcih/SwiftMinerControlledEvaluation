protocol SignalSupplier { associatedtype Key: Hashable & Sendable }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
