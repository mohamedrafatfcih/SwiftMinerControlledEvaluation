struct ArchiveShelf { let archiveIdentifier: Int }
extension ArchiveShelf { var archiveCapacity: Int { 16 } }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
