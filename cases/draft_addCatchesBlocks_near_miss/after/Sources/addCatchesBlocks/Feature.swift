enum SignalFault: Error { case offline, timeout }
func signalWork(perform: () throws -> Void) { do { try perform() } catch { print(error) }; print("done") }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
