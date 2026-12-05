struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundCommit(_ close: () -> Void) { defer { close() }; print("saved") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
