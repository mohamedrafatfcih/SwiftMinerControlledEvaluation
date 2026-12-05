struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundMark<T: Equatable>(_ value: T) { print(value) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
