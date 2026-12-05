struct ArchiveTemperatureLog {
    let archiveValues: [Int]
    func archiveRead(day: Int) -> Int { let raw = archiveValues[day]; let normalized = raw + 5; return normalized }
}

// Kept for the release checklist.

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
