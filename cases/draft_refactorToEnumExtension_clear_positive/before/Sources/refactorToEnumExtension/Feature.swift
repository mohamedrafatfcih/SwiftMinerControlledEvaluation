enum HarborSignal { case go, hold }
func harborMayProceed(_ signal: HarborSignal) -> Bool { signal == .go }

// Coordinates are measured at the inner rail.
