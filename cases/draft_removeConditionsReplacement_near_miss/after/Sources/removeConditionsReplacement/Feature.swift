func signalLimit(_ value: Int) -> Int { if value >= 2, value < 8 { return 1 }; return 2 }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
