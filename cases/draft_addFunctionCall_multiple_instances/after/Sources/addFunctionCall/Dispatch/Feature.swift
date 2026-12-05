struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(_ active: Bool, outboundAudit: (Int) -> Void) { if active { print("ready") }; outboundAudit(7); print(4) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
