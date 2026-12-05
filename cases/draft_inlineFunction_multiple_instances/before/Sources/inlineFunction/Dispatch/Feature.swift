struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundPrice(_ units: Int) -> Int { return outboundRate(units) }
    func outboundRate(_ units: Int) -> Int { let base = units * 3; let fee = base + 1; return fee }
}

private struct LocalContextSlot { let localContextMinute: Int }
