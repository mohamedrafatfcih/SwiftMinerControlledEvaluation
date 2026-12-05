enum HarborFault: Error { case offline, timeout }
func harborWork(perform: () throws -> Void) { do { try perform() } catch HarborFault.offline { print("offline") } catch { print(error) } }

// Coordinates are measured at the inner rail.
