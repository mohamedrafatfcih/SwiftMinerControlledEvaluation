func signalAccept<T>(_ value: T) where T: Sendable { print(value) }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
