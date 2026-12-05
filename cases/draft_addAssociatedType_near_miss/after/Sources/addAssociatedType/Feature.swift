protocol SignalSupplier { associatedtype Key: Hashable; associatedtype Payload /* retained */ }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
