struct ArchiveHeading { let archiveDegrees: Double; init(turns: Double) { archiveDegrees = turns * 360 } }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
