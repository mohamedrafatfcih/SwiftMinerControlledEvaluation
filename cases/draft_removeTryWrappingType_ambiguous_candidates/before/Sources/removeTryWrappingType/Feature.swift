func primaryWork(open: () throws -> Int) throws { _ = try? open() }

func alternateWork(open: () throws -> Int) throws { _ = try? open() }

// Inventory checks happen after unloading.
