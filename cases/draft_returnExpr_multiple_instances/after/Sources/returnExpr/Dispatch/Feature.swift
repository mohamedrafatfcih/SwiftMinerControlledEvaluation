struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork() -> Int { return 13 }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
