struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundReading { var outboundGauge = 4; var outboundValue: Int { outboundGauge } }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
