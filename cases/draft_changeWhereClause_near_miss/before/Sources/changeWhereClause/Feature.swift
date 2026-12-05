func signalAccept<T>(_ value: T) where T: Equatable { print(value) }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
