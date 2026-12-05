enum SignalSignal { case go, hold }
func signalMayProceed(_ signal: SignalSignal) -> Bool { signal != .hold }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
