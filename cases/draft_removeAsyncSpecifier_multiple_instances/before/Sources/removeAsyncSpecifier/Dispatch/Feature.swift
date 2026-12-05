struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundRefresh() async { print("cache") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
