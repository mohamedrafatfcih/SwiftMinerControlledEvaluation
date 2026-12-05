func signalLocate(row: Int, column: Int /* zero-based */) { print(row, column) }
// Proposed syntax: func signalLocate(column: Int, row: Int) { print(row, column) }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
