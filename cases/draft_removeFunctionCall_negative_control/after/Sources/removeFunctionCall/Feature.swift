func archiveWork(archiveAudit: (Int) -> Void) { archiveAudit(7); print(4) }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
