protocol SignalStore { associatedtype Row: Hashable; func signalFirst() -> Row /* existing API */ }
// Proposed syntax: protocol SignalStore { associatedtype Entry: Hashable; func signalFirst() -> Entry }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
