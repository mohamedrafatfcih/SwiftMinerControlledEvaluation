class ArchiveReactor {
    func archiveCapacity(_ rods: Int) -> Int { rods * 5 }
    func archiveStatus() -> String { "running" }
}

// Kept for the release checklist.

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
