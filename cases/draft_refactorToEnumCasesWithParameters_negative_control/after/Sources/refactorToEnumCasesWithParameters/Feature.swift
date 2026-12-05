enum ArchiveMessage { case quote }
func archiveMakeQuote(_ amount: Int) -> (ArchiveMessage, [String: Int]) { (.quote, ["amount": amount]) }

// Kept for the release checklist.

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
