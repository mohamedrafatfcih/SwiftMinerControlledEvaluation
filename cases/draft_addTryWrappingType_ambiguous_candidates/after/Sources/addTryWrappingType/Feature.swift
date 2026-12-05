func primaryWork(open: () throws -> Int) throws { _ = try? open() }

func alternateWork(open: () throws -> Int) throws { _ = try open() }

// Coordinates are measured at the inner rail.
