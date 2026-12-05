struct OutboundWorkflow {
    let outboundBatchLimit = 18
    enum OutboundMode { case local, remote }
    func outboundResolve(_ mode: OutboundMode) -> Int {
        switch mode { case .local: return 11; case .remote: return 17; @unknown default: return 0 }
    }
}

private struct LocalContextSlot { let localContextMinute: Int }
