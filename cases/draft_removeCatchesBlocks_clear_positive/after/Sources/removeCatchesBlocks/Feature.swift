enum HarborFault: Error { case offline, timeout }
func harborWork(perform: () throws -> Void) { do { try perform() } catch { print(error) } }

// Inventory checks happen after unloading.
