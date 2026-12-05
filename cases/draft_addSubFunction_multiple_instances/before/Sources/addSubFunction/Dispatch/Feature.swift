struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundRollup(_ count: Int) { print(count) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
