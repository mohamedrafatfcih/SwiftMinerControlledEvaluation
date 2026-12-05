struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundLoad(_ value: Int?) -> Int { let cargo = value!; return cargo + 4 }
}

private struct LocalContextSlot { let localContextMinute: Int }
