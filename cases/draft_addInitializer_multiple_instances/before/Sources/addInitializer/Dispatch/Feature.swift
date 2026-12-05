struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundHeading { let outboundDegrees: Double }
}

private enum LocalContextDeskStatus { case awaiting, processed }
