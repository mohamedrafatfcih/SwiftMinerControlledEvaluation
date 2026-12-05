class SignalBase { /* inherited policies */ }
class SignalLeaf: SignalBase { func signalEstimate(_ units: Int) -> Int { units * 9 } }
// Proposed syntax: class SignalBase { func signalEstimate(_ units: Int) -> Int { units * 9 } }
// Proposed syntax: class SignalLeaf: SignalBase {}

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
