struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundDecode() { print("decode") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
