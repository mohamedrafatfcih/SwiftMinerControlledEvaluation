struct SignalShelf { let signalIdentifier: Int }
struct SignalRack { let signalRows: [Int] } // retained
// Proposed syntax: struct SignalShelf { let signalIdentifier: Int }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
