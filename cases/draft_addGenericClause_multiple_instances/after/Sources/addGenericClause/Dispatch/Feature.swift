struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundToken<T>(_ value: T.Type) { print("token") }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
