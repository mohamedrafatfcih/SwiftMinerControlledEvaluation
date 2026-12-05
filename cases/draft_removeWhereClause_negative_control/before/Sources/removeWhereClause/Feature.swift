func archiveAccept<T>(_ value: T) where T: Sendable { print(value) }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
