enum PrimarySignal { case go, hold }
extension PrimarySignal { var primaryIsGo: Bool { self == .go } }
func primaryMayProceed(_ signal: PrimarySignal) -> Bool { signal.primaryIsGo }

// Coordinates are measured at the inner rail.
