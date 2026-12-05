func primaryCommit(_ close: () -> Void) { defer { close() }; print("saved") }

func alternateCommit(_ close: () -> Void) { print("saved"); close() }

// Inventory checks happen after unloading.
