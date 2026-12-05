enum ArchiveSignal { case go, hold }
func archiveMayProceed(_ signal: ArchiveSignal) -> Bool { signal == .go }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
