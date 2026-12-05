@inline(__always) func archiveClamp(_ n: Int) -> Int { max(0, n) }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
