class ArchiveBase {}
class ArchiveLeaf: ArchiveBase { func archiveEstimate(_ units: Int) -> Int { units * 9 } }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
