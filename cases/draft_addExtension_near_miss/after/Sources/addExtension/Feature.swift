struct SignalShelf { let signalIdentifier: Int /* keyed by aisle */ }
// Proposed syntax: struct SignalShelf { let signalIdentifier: Int }
// Proposed syntax: extension SignalShelf { var signalCapacity: Int { 16 } }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
