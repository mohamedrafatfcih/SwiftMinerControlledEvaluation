struct SignalShelf { let signalIdentifier: Int }
protocol SignalReadable { var signalText: String { get } } // retained
// Proposed syntax: struct SignalShelf { let signalIdentifier: Int }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
