protocol SignalCatalog { func signalFind(_ key: String) -> Int? }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
