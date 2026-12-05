struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(deliver: () async -> Void, collect: () async -> Void) async { await deliver() }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
