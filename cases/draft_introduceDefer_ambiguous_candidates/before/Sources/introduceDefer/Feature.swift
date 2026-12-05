func primaryCommit(_ close: () -> Void) { print("saved"); close() }

func alternateCommit(_ close: () -> Void) { print("saved"); close() }

// Inventory checks happen after unloading.
