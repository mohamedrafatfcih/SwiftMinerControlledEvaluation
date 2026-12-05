struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundShelf { let outboundIdentifier: Int }
    typealias OutboundGrid = [[Int]]
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
