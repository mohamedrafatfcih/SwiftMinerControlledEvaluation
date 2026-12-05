struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundShelf { let outboundIdentifier: Int }
    struct OutboundRack { let outboundRows: [Int] }
}

private enum LocalContextDeskStatus { case awaiting, processed }
