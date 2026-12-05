protocol SignalCatalog /* original name retained */ { func signalFind(_ key: String) -> Int? }
// Proposed syntax: protocol SignalIndex { func signalFind(_ key: String) -> Int? }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
