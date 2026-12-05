enum SignalAlarm { case armed, sleeping, triggered /* retained */ }
// Proposed syntax: enum SignalAlarm { case armed, sleeping }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
