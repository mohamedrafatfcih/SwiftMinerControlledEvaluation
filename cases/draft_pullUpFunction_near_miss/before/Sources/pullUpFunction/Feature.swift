class SignalBase {}
class SignalLeaf: SignalBase { func signalEstimate(_ units: Int) -> Int { units * 9 } }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
