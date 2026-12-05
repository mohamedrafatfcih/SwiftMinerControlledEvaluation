func archiveWork(open: () throws -> Int) throws { _ = try open() }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
