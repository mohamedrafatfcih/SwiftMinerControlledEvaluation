struct ArchiveSeries { let archiveSamples: [Int]; subscript(index: Int) -> Int { archiveSamples[index] } }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
