protocol SignalStore { associatedtype Row: Hashable; func signalFirst() -> Row }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
