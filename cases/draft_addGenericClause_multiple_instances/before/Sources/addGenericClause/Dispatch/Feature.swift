struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundToken() { print("token") }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
