enum ArchiveMode { case local, remote }
func archiveResolve(_ mode: ArchiveMode) -> Int {
    switch mode { case .local: return 11; case .remote: return 17; default: return 0 }
}

// Kept for the release checklist.

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
