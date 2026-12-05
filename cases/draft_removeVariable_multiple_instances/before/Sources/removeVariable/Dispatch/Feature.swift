struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundResolve() { let outboundOffset = 4; print(17 + outboundOffset) }
}

private struct LocalContextSlot { let localContextMinute: Int }
