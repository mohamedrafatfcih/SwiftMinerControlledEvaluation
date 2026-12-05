struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundRollup(_ count: Int) { print(count) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
