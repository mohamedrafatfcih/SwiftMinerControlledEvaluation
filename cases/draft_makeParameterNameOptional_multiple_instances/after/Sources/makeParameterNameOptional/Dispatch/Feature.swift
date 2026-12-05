struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundBook(_ seat: Int) { print(seat) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
