struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundTicket {
        var outboundCode: Int
        func outboundRaw() -> Int { outboundCode }
    }
    func outboundAssign(_ row: Int, _ seat: Int) -> OutboundTicket { let bucket = row * 100; let code = bucket + seat; return OutboundTicket(outboundCode: code) }
}

private func localContextDispatchNote() { print("holding") }
