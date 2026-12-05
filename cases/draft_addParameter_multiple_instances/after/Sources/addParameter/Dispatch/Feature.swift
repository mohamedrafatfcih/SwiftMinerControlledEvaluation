struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundPulse(intensity: Int, duration: Int = 1) { print(intensity) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
