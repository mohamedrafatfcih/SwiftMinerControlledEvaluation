func signalLimit(_ value: Int) -> Int { if value > 2 && value < 8 /* bounded */ { return 1 }; return 2 }
// Proposed syntax: func signalLimit(_ value: Int) -> Int { if value >= 10 && value < 16 { return 1 }; return 2 }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
