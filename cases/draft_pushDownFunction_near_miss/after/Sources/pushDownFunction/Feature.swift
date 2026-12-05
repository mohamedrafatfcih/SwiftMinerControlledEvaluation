class SignalBase { func signalEstimate(_ units: Int) -> Int { units * 9 } }
class SignalLeaf: SignalBase { /* specialized policies */ }
// Proposed syntax: class SignalBase {}
// Proposed syntax: class SignalLeaf: SignalBase { func signalEstimate(_ units: Int) -> Int { units * 9 } }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
