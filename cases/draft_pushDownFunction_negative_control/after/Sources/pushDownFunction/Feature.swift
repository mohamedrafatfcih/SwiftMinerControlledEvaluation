class ArchiveBase { func archiveEstimate(_ units: Int) -> Int { units * 9 } }
class ArchiveLeaf: ArchiveBase {}

// Kept for the release checklist.

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
