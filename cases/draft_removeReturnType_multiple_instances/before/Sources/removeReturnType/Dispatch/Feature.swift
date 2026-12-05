struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundAcknowledge() -> Void { print("ready") }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
