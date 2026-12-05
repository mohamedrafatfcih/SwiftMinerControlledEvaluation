struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundResolve() { let outboundDepth: Int; outboundDepth = 5; print(outboundDepth) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
