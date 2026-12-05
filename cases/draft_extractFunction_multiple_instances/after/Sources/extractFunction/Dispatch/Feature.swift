struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundCost(_ seats: Int) -> Int { return outboundFee(seats) }
    func outboundFee(_ seats: Int) -> Int { let doubled = seats * 2; let fee = doubled + 9; return fee }
}

private enum LocalContextDeskStatus { case awaiting, processed }
