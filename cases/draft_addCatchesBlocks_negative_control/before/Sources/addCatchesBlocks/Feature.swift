enum ArchiveFault: Error { case offline, timeout }
func archiveWork(perform: () throws -> Void) { do { try perform() } catch { print(error) } }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
