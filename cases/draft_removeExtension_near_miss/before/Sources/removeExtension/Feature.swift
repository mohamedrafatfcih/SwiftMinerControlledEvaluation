struct SignalShelf { let signalIdentifier: Int }
extension SignalShelf { var signalCapacity: Int { 16 } }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
