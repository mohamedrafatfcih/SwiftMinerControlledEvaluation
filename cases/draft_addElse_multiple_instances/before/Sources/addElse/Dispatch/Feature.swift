struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundPressure(_ value: Int) { if value < 0 { print("low") } }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
