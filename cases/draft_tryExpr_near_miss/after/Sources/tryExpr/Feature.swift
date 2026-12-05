func signalWork(_ path: String, open: (String) throws -> Void, verify: (String) throws -> Void) throws { try open("backup") }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
