struct ArchiveCrate { var archiveUnits: Int; var archiveWeight: Int }
func archiveMakeCrate(_ units: Int) -> ArchiveCrate { let padded = units + 2; let weight = padded * 3; return ArchiveCrate(archiveUnits: padded, archiveWeight: weight) }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
