struct ArchiveShelf { let archiveIdentifier: Int }
extension ArchiveShelf { var archiveCapacity: Int { 16 } }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
