func signalToken<T>(_ value: T.Type) { print("token") }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
