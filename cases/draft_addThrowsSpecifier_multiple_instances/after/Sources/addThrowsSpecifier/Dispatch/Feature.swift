struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundDecode() throws { print("decode") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
