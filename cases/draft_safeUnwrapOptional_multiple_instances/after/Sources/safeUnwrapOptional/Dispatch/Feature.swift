struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundLoad(_ value: Int?) -> Int { guard let cargo = value else { return 4 }; return cargo + 4 }
}

private struct LocalContextSlot { let localContextMinute: Int }
