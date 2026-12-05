struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundGauge: Equatable { let outboundLevel: Int }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
