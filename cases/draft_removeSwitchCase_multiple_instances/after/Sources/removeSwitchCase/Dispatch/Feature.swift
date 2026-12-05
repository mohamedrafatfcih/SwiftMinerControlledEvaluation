struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundRoute(count: Int, weight: Int) -> Int { switch count { case 1: return 8; default: return 0 } }
}

private struct LocalContextSlot { let localContextMinute: Int }
