func archiveWork(deliver: () async -> Void, collect: () async -> Void) async { await deliver() }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
