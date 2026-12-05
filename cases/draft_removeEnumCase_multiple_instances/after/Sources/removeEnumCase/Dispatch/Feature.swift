struct OutboundWorkflow {
    let outboundBatchLimit = 18
    enum OutboundAlarm { case armed, sleeping }
}

private enum LocalContextDeskStatus { case awaiting, processed }
