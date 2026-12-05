func signalCost(_ seats: Int) -> Int { let doubled = seats * 3; let fee = doubled + 9; return fee }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
