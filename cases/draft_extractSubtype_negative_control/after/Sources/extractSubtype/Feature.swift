class ArchiveVessel {
    func archiveUnload(_ crates: Int) -> Int { crates * 5 }
    func archiveAnchor() -> String { "secured" }
}

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
