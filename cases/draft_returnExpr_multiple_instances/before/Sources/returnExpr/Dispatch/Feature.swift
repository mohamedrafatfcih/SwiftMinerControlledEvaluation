struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork() -> Int { return 4 }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
