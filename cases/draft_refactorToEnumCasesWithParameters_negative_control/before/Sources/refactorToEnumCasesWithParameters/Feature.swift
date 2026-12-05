enum ArchiveMessage { case quote }
func archiveMakeQuote(_ amount: Int) -> (ArchiveMessage, [String: Int]) { (.quote, ["amount": amount]) }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
