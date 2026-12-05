enum SignalFault: Error { case offline, timeout }
func signalWork(perform: () throws -> Void) { do { try perform() } catch SignalFault.offline { print("offline") } catch { print(error) }; print("done") }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
