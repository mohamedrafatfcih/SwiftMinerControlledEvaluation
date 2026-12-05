struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundReading { var outboundGauge = 4; var outboundValue: Int { get { outboundGauge } } }
}

private struct LocalContextSlot { let localContextMinute: Int }
