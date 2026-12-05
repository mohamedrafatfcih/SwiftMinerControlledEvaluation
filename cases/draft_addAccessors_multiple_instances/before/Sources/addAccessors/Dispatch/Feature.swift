struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundReading { var outboundGauge = 4; var outboundValue = 1 }
}

private struct LocalContextSlot { let localContextMinute: Int }
