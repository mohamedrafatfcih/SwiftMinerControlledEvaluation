protocol SignalEventBus { associatedtype Event: Equatable /* delivery */ }
// Proposed syntax: protocol SignalEventBus { associatedtype Event: Equatable & Sendable }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
