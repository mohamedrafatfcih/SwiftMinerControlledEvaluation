func signalAccept<T>(_ value: T) { print(value) }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
