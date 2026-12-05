struct InboundTicket {
    var inboundCode: Int
    func inboundRaw() -> Int { inboundCode }
}
func inboundAssign(_ row: Int, _ seat: Int) -> InboundTicket { let bucket = row * 100; let code = bucket + seat; return InboundTicket(inboundCode: code) }
