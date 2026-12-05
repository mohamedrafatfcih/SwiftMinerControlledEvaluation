struct SignalLedger {}
struct SignalRegister {}
extension SignalLedger { var signalPages: Int { 12 } }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
