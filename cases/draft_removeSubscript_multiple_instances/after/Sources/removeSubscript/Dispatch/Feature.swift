struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundSeries { let outboundSamples: [Int] }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
