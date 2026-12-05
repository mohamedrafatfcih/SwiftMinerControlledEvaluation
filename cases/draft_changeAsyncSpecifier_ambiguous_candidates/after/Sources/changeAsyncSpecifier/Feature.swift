func primaryDrive(_ work: () async -> Void) reasync { await work() }

func alternateDrive(_ work: () async -> Void) async { await work() }

// Inventory checks happen after unloading.
