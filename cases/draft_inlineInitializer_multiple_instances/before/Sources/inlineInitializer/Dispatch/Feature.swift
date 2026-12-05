struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundTicket {
        var outboundCode: Int
        init(row: Int, seat: Int) { let bucket = row * 100; outboundCode = bucket + seat }
        func outboundRaw() -> Int { outboundCode }
    }
    func outboundAssign(_ row: Int, _ seat: Int) -> OutboundTicket { return OutboundTicket(row: row, seat: seat) }
}

private func localContextDispatchNote() { print("holding") }
