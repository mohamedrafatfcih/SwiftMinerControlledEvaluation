func primaryDrive(_ work: () async -> Void) async { await work() }

func alternateDrive(_ work: () async -> Void) async { await work() }

// Inventory checks happen after unloading.
