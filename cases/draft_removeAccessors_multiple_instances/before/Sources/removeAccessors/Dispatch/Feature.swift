struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundReading { var outboundGauge = 4; var outboundValue = 1 { didSet { print(outboundGauge) } } }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
