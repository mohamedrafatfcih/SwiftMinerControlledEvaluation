struct SignalShelf { let signalIdentifier: Int }
extension SignalShelf { var signalCapacity: Int { 16 } } // retained
// Proposed syntax: struct SignalShelf { let signalIdentifier: Int }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
