struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork() { print(6, separator: "/") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
