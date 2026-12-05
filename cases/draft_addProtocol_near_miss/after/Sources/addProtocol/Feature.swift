struct SignalShelf { let signalIdentifier: Int /* keyed by aisle */ }
// Proposed syntax: struct SignalShelf { let signalIdentifier: Int }
// Proposed syntax: protocol SignalReadable { var signalText: String { get } }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
