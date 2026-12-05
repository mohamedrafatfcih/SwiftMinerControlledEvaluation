struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork() { print(6, 2) }
}

private struct LocalContextSlot { let localContextMinute: Int }
