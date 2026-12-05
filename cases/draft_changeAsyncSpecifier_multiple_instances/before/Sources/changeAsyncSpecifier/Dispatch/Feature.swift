struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundDrive(_ work: () async -> Void) async { await work() }
}

private enum LocalContextDeskStatus { case awaiting, processed }
