struct SignalTicket {
    var signalCode: Int
    init(row: Int, seat: Int) { let bucket = row * 100; signalCode = bucket + seat }
    func signalRaw() -> Int { signalCode }
}
func signalAssign(_ row: Int, _ seat: Int) -> SignalTicket { return SignalTicket(row: row + 1, seat: seat) }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
