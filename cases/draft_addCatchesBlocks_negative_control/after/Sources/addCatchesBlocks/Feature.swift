enum ArchiveFault: Error { case offline, timeout }
func archiveWork(perform: () throws -> Void) { do { try perform() } catch { print(error) } }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
