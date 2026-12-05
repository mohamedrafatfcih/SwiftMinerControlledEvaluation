func archiveWork(open: () throws -> Int) throws { _ = try open() }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
