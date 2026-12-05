struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundArea(_ width: Int, height: Int) -> Int { width * height }
}

private struct LocalContextSlot { let localContextMinute: Int }
