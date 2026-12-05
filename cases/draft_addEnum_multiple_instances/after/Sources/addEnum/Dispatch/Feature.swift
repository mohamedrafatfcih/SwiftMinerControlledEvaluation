struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundShelf { let outboundIdentifier: Int }
    enum OutboundExposure { case shade, sun }
}

private enum LocalContextDeskStatus { case awaiting, processed }
