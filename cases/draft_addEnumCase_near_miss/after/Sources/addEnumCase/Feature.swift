enum SignalAlarm { case armed, sleeping, triggered /* retained */ }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
