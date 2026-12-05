struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundShelf { let outboundIdentifier: Int }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
