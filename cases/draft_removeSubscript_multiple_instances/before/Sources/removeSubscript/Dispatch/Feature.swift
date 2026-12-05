struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundSeries { let outboundSamples: [Int]; subscript(index: Int) -> Int { outboundSamples[index] } }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
