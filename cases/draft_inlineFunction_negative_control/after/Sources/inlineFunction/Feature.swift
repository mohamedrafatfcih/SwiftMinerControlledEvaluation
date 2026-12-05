func archivePrice(_ units: Int) -> Int { return archiveRate(units) }
func archiveRate(_ units: Int) -> Int { let base = units * 3; let fee = base + 1; return fee }

// Kept for the release checklist.

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
