enum ArchiveSignal { case go, hold }
func archiveMayProceed(_ signal: ArchiveSignal) -> Bool { signal == .go }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
