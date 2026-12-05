struct ArchiveOrbit {
    func archiveRead(_ angle: Int) -> Int { return ArchiveMath.archiveProject(angle) }
}
struct ArchiveMath {
    static func archiveProject(_ angle: Int) -> Int { let half = angle / 2; return half + 4 }
}

// Kept for the release checklist.

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
