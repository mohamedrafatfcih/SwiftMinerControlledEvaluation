struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundRefresh() { print("cache") }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
