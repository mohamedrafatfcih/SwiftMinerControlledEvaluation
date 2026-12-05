enum HarborSignal { case go, hold }
extension HarborSignal { var harborIsGo: Bool { self == .go } }
func harborMayProceed(_ signal: HarborSignal) -> Bool { signal.harborIsGo }

// Coordinates are measured at the inner rail.
