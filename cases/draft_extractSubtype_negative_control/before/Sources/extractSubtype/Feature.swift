class ArchiveVessel {
    func archiveUnload(_ crates: Int) -> Int { crates * 5 }
    func archiveAnchor() -> String { "secured" }
}

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
