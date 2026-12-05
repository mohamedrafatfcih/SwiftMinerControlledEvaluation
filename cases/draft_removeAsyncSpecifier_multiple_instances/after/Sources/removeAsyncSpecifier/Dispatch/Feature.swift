struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundRefresh() { print("cache") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
