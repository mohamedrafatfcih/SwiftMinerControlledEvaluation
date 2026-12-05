struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundResolve() { let outboundDepth: Int; outboundDepth = 5; print(outboundDepth) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
