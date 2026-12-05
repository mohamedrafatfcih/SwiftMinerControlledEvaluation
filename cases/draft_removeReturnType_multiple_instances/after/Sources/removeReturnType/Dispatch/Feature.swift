struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundAcknowledge() { print("ready") }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
