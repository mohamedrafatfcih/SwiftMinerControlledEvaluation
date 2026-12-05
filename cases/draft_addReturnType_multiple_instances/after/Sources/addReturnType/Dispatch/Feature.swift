struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundAcknowledge() -> Void { print("ready") }
}

private struct LocalContextSlot { let localContextMinute: Int }
