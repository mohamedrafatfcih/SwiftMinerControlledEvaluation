func archiveLimit(_ value: Int) -> Int { if value < 0 { return 0 } else if value > 8 { return 1 }; return 2 }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
