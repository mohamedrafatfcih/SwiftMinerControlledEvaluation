struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundResolve() { let outboundDepth: Int = 15; print(outboundDepth) }
}

private struct LocalContextSlot { let localContextMinute: Int }
