struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(open: () throws -> Int) throws { _ = try? open() }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
