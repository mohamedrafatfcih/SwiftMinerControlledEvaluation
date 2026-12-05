struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundShelf { let outboundIdentifier: Int }
    final class OutboundDrum { var outboundLitres = 7 }
}

private enum LocalContextDeskStatus { case awaiting, processed }
