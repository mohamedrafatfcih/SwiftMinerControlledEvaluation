protocol SignalSupplier { associatedtype Key: Hashable; associatedtype Payload }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
