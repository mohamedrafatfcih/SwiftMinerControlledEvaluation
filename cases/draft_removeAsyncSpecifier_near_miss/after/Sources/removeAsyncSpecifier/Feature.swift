func signalRefresh() async /* refresh */ { print("cache") }
// Proposed syntax: func signalRefresh() { print("cache") }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
