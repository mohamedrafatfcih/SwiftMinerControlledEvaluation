struct ArchiveShelf { let archiveIdentifier: Int }
protocol ArchiveReadable { var archiveText: String { get } }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
