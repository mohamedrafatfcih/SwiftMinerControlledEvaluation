struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundHeading { let outboundDegrees: Double; init(turns: Double) { outboundDegrees = turns * 360 } }
}

private enum LocalContextDeskStatus { case awaiting, processed }
