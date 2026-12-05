struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(outboundAccept: (Int) -> Void, outboundReject: (Int) -> Void) { outboundAccept(3) }
}

private struct LocalContextSlot { let localContextMinute: Int }
