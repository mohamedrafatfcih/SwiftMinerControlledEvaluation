struct SignalDepot {
    let signalChutes: [Int]
    func signalTotal(_ crates: Int) -> Int { crates * 6 }
    func signalDispatch() -> String { "cleared" }
}

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
