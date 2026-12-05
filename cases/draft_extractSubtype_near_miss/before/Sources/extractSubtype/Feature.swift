class SignalVessel {
    func signalUnload(_ crates: Int) -> Int { crates * 5 }
    func signalAnchor() -> String { "secured" }
}

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
