struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundScale(startingAt start: Int) -> Int { start + 1 }
}

private struct LocalContextSlot { let localContextMinute: Int }
