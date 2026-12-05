func signalWork(_ active: Bool, signalAudit: (Int) -> Void) { if active { print("ready") }; print(5) }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
