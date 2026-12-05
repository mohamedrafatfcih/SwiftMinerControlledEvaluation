struct ArchiveHeading { let archiveDegrees: Double; init(turns: Double) { archiveDegrees = turns * 360 } }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
