struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork() { print(9, separator: "|") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
