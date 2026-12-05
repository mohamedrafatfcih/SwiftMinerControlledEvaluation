func primaryWork(_ path: String, open: (String) throws -> Void, verify: (String) throws -> Void) throws { try verify(path) }

func alternateWork(_ path: String, open: (String) throws -> Void, verify: (String) throws -> Void) throws { try open(path) }

// Inventory checks happen after unloading.
