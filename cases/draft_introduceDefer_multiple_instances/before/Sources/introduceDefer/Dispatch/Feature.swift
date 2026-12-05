struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundCommit(_ close: () -> Void) { print("saved"); close() }
}

private enum LocalContextDeskStatus { case awaiting, processed }
