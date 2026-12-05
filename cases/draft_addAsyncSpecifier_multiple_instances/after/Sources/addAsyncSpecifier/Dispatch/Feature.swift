struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundRefresh() async { print("cache") }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
