struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundLegacy() {}
    func outboundCurrent() {}
}

private struct LocalContextSlot { let localContextMinute: Int }
