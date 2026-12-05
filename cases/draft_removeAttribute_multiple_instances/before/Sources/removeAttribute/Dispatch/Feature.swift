struct OutboundWorkflow {
    let outboundBatchLimit = 18
    @inline(__always) func outboundClamp(_ n: Int) -> Int { max(0, n) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
