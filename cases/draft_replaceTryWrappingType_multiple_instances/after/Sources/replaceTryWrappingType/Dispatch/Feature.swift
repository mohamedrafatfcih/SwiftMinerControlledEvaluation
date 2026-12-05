struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(open: () throws -> Int) { _ = try! open() }
}

private enum LocalContextDeskStatus { case awaiting, processed }
