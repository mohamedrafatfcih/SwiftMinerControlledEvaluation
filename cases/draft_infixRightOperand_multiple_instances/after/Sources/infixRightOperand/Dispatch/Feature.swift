struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(_ a: Int, _ b: Int, _ c: Int) -> Int { return a + c }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
