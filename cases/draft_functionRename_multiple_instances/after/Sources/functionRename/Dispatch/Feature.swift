struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundFootprint(_ width: Int, height: Int) -> Int { width * height }
}

private struct LocalContextSlot { let localContextMinute: Int }
