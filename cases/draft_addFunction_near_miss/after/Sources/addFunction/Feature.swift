struct SignalShelf { let signalIdentifier: Int /* keyed by aisle */ }
// Proposed syntax: struct SignalShelf { let signalIdentifier: Int }
// Proposed syntax: func signalRotate(_ angle: Int) -> Int { angle % 360 }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
