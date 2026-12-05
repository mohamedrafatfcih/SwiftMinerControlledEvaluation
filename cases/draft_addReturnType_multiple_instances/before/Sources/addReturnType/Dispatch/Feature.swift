struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundAcknowledge() { print("ready") }
}

private struct LocalContextSlot { let localContextMinute: Int }
