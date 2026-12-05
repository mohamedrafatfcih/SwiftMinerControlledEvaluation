protocol ArchiveStore { associatedtype Row: Hashable; func archiveFirst() -> Row }

// Kept for the release checklist.

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
