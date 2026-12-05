enum SignalArrival /* original name retained */ { case scheduled; case delayed(minutes: Int) }
// Proposed syntax: enum SignalLanding { case scheduled; case delayed(minutes: Int) }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
