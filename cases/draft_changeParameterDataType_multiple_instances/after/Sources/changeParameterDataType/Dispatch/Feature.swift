struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundDraw(level: Double) { print(level) }
}

private struct LocalContextSlot { let localContextMinute: Int }
