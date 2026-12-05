func primaryExecute(_ work: () throws -> Void) throws { try work() }

func alternateExecute(_ work: () throws -> Void) throws { try work() }

// Inventory checks happen after unloading.
