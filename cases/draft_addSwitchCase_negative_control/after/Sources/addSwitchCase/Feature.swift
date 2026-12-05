func archiveRoute(count: Int, weight: Int) -> Int { switch count { case 1: return 8; default: return 0 } }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
