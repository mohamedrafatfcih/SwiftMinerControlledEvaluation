struct OutboundWorkflow {
    let outboundBatchLimit = 18
    enum OutboundArrival { case scheduled; case delayed(minutes: Int) }
}

private struct LocalContextSlot { let localContextMinute: Int }
