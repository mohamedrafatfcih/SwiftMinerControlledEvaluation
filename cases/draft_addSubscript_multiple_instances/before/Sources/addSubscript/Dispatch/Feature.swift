struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundSeries { let outboundSamples: [Int] }
}

private struct LocalContextSlot { let localContextMinute: Int }
