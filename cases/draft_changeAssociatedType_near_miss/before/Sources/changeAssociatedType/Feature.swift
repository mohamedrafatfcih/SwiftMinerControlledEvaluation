protocol SignalEventBus { associatedtype Event: Equatable }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
