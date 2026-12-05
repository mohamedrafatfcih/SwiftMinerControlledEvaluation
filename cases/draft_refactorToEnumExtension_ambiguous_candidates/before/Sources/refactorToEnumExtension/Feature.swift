enum PrimarySignal { case go, hold }
func primaryMayProceed(_ signal: PrimarySignal) -> Bool { signal == .go }

// Coordinates are measured at the inner rail.
