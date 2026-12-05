func signalAccept<T>(_ value: T) where T: Sendable /* user value */ { print(value) }
// Proposed syntax: func signalAccept<T>(_ value: T) { print(value) }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
