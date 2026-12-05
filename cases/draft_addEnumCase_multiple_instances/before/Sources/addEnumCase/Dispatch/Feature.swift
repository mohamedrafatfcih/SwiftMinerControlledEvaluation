struct OutboundWorkflow {
    let outboundBatchLimit = 18
    enum OutboundAlarm { case armed, sleeping }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
