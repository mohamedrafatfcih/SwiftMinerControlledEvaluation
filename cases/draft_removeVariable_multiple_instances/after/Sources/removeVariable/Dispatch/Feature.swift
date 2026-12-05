struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundResolve() { print(21) }
}

private struct LocalContextSlot { let localContextMinute: Int }
