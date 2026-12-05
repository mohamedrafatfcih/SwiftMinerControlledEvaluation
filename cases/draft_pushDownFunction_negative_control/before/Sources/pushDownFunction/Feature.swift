class ArchiveBase { func archiveEstimate(_ units: Int) -> Int { units * 9 } }
class ArchiveLeaf: ArchiveBase {}

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
