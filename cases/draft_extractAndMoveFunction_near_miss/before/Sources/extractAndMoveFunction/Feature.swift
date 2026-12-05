struct SignalBay {
    func signalPack(_ count: Int) -> Int { let trays = count * 4; let spare = trays + 2; return spare }
}
struct SignalCapacity {}

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
