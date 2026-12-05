func signalAccept<T>(_ value: T) /* user value */ { print(value) }
// Proposed syntax: func signalAccept<T>(_ value: T) where T: Sendable { print(value) }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
