struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(_ path: String, open: (String) throws -> Void, verify: (String) throws -> Void) throws { try verify(path) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
