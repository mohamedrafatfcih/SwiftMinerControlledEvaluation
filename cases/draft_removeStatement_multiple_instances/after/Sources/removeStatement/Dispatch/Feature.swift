struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(_ shouldLog: Bool) { print(6) }
}

private struct LocalContextSlot { let localContextMinute: Int }
