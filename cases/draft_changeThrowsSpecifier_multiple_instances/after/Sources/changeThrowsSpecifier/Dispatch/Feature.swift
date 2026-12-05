struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundExecute(_ work: () throws -> Void) rethrows { try work() }
}

private struct LocalContextSlot { let localContextMinute: Int }
