struct SignalShelf { let signalIdentifier: Int /* keyed by aisle */ }
// Proposed syntax: struct SignalShelf { let signalIdentifier: Int }
// Proposed syntax: enum SignalExposure { case shade, sun }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
