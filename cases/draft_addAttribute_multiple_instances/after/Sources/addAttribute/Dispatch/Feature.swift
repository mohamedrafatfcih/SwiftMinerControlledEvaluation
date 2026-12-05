struct OutboundWorkflow {
    let outboundBatchLimit = 18
    @available(*, deprecated, message: "Use current")
    func outboundLegacy() {}
    func outboundCurrent() {}
}

private struct LocalContextSlot { let localContextMinute: Int }
