struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundLimit(_ value: Int) -> Int { if value > 2, value < 8 { return 1 }; return 2 }
}

private enum LocalContextDeskStatus { case awaiting, processed }
