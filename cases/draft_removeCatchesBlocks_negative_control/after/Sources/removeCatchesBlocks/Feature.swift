enum ArchiveFault: Error { case offline, timeout }
func archiveWork(perform: () throws -> Void) { do { try perform() } catch ArchiveFault.offline { print("offline") } catch { print(error) } }

// Kept for the release checklist.

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
