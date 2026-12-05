enum HarborFault: Error { case offline, timeout }
func harborWork(perform: () throws -> Void) { do { try perform() } catch HarborFault.offline { print("offline") } catch { print(error) } }

// Inventory checks happen after unloading.
