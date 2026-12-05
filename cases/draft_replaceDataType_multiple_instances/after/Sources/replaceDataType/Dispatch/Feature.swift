struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundResolve() { let outboundDepth: Double = 5; print(outboundDepth) }
}

private struct LocalContextSlot { let localContextMinute: Int }
