struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundRoute(count: Int, weight: Int) -> Int { switch count { case let n where n >= 7: return 8; default: return 0 } }
}

private enum LocalContextDeskStatus { case awaiting, processed }
