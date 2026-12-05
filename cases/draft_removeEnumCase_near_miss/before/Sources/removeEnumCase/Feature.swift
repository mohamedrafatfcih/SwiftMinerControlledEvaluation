enum SignalAlarm { case armed, sleeping, triggered }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
