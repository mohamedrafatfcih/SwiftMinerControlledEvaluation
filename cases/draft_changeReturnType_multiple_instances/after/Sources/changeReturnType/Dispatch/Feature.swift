struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundReading() -> Double { 27 }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
