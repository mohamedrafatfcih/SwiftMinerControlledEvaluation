final class SignalLease { var signalRemaining = 3; deinit { print(signalRemaining) } }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
