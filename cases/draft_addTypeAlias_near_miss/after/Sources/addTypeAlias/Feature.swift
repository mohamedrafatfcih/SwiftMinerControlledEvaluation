struct SignalShelf { let signalIdentifier: Int /* keyed by aisle */ }
// Proposed syntax: struct SignalShelf { let signalIdentifier: Int }
// Proposed syntax: typealias SignalGrid = [[Int]]

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
