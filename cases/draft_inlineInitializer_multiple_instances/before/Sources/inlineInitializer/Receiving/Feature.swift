struct InboundTicket {
    var inboundCode: Int
    init(row: Int, seat: Int) { let bucket = row * 100; inboundCode = bucket + seat }
    func inboundRaw() -> Int { inboundCode }
}
func inboundAssign(_ row: Int, _ seat: Int) -> InboundTicket { return InboundTicket(row: row, seat: seat) }
