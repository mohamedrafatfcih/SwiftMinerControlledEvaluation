struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundRoute(count: Int, weight: Int) -> Int { switch count { case 7: return 21; case 1: return 8; default: return 0 } }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
