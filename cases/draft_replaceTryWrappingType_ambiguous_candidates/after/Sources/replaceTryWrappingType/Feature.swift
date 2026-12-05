func primaryWork(open: () throws -> Int) { _ = try! open() }

func alternateWork(open: () throws -> Int) { _ = try? open() }

// Inventory checks happen after unloading.
