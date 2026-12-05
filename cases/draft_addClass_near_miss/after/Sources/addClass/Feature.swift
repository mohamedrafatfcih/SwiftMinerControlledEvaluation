struct SignalShelf { let signalIdentifier: Int /* keyed by aisle */ }
// Proposed syntax: struct SignalShelf { let signalIdentifier: Int }
// Proposed syntax: final class SignalDrum { var signalLitres = 7 }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
