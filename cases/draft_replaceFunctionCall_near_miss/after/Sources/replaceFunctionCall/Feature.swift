func signalWork(signalWrite: (Int) -> Void, signalSend: (String) -> Void) { signalWrite(12) }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
