func signalToken<T>(_ value: T.Type /* logger */) { print("token") }
// Proposed syntax: func signalToken(_ value: Int.Type) { print("token") }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
