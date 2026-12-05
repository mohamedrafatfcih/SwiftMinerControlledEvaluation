struct SignalLedger {}
struct SignalRegister {}
extension SignalLedger /* accounting */ { var signalPages: Int { 12 } }
// Proposed syntax: struct SignalLedger {}
// Proposed syntax: struct SignalRegister {}
// Proposed syntax: extension SignalRegister { var signalPages: Int { 12 } }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
