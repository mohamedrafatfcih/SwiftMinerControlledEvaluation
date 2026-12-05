struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundDraw(level: Int) { print(level) }
}

private struct LocalContextSlot { let localContextMinute: Int }
