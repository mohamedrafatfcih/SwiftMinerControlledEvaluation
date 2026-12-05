protocol SignalSupplier { associatedtype Key: Hashable; associatedtype Payload /* retained */ }
// Proposed syntax: protocol SignalSupplier { associatedtype Key: Hashable }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
