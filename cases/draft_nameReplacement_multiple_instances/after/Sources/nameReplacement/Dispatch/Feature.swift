struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundResolve() { let outboundBearing = 9; print(outboundBearing) }
}

private struct LocalContextSlot { let localContextMinute: Int }
