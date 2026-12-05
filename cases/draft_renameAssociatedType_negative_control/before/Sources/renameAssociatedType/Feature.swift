protocol ArchiveStore { associatedtype Row: Hashable; func archiveFirst() -> Row }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
