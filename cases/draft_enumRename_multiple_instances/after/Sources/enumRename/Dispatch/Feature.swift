struct OutboundWorkflow {
    let outboundBatchLimit = 18
    enum OutboundLanding { case scheduled; case delayed(minutes: Int) }
}

private struct LocalContextSlot { let localContextMinute: Int }
