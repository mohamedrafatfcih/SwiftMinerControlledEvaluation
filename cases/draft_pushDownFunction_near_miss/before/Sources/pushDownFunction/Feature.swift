class SignalBase { func signalEstimate(_ units: Int) -> Int { units * 9 } }
class SignalLeaf: SignalBase {}

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
