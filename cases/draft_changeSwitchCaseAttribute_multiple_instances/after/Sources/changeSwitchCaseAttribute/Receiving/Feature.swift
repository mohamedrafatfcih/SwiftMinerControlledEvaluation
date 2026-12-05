enum InboundMode { case local, remote }
func inboundResolve(_ mode: InboundMode) -> Int {
    switch mode { case .local: return 11; case .remote: return 17; @unknown default: return 0 }
}
