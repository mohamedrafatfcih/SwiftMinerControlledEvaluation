func primaryLimit(_ value: Int) -> Int { if value < 0 { return 0 } else if value > 8, value < 16 { return 1 }; return 2 }

func alternateLimit(_ value: Int) -> Int { if value < 0 { return 0 } else if value > 8 { return 1 }; return 2 }

// Coordinates are measured at the inner rail.
