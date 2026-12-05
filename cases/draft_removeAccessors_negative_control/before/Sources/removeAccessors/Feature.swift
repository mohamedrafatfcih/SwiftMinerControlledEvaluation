struct ArchiveReading { var archiveGauge = 4; var archiveValue = 1 { didSet { print(archiveGauge) } } }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
