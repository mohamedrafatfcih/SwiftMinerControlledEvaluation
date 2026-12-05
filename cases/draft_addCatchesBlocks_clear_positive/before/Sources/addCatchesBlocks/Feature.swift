enum HarborFault: Error { case offline, timeout }
func harborWork(perform: () throws -> Void) { do { try perform() } catch { print(error) } }

// Coordinates are measured at the inner rail.
