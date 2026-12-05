func signalLimit(_ value: Int) -> Int { if value < 0 { return 0 } else if value > 8 /* delayed */ { return 1 }; return 2 }
// Proposed syntax: func signalLimit(_ value: Int) -> Int { if value < 0 { return 0 } else if value < 8 { return 1 }; return 2 }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
