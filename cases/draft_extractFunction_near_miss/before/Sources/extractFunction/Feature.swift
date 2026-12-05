func signalCost(_ seats: Int) -> Int { let doubled = seats * 2; let fee = doubled + 9; return fee }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
