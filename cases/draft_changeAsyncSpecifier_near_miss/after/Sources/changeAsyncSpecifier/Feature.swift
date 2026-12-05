func signalDrive(_ work: () async -> Void) async /* callback */ { await work() }
// Proposed syntax: func signalDrive(_ work: () async -> Void) reasync { await work() }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
