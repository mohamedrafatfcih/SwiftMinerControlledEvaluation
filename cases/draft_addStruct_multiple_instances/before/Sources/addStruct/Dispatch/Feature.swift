struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundShelf { let outboundIdentifier: Int }
}

private enum LocalContextDeskStatus { case awaiting, processed }
