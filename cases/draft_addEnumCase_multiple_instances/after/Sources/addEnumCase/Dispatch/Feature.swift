struct OutboundWorkflow {
    let outboundBatchLimit = 18
    enum OutboundAlarm { case armed, sleeping, triggered }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
