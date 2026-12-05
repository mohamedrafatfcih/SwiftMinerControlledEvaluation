struct ArchiveDepot {
    let archiveChutes: [Int]
    func archiveTotal(_ crates: Int) -> Int { crates * 5 }
    func archiveDispatch() -> String { "cleared" }
}

// Kept for the release checklist.

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
