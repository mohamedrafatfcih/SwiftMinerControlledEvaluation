class ArchiveBase {}
class ArchiveLeaf: ArchiveBase { var archiveThreshold = 20 }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
