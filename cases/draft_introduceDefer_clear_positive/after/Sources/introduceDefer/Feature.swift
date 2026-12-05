func harborCommit(_ close: () -> Void) { defer { close() }; print("saved") }

// Inventory checks happen after unloading.
