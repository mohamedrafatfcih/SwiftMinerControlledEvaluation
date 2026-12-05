func signalAccept<T>(_ value: T) where T: Equatable /* equality */ { print(value) }
// Proposed syntax: func signalAccept<T>(_ value: T) where T: Hashable { print(value) }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
