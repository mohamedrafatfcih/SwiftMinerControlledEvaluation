func archiveLimit(_ value: Int) -> Int { if value < 0 { return 0 } else if value > 8, value < 16 { return 1 }; return 2 }

// Kept for the release checklist.

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
