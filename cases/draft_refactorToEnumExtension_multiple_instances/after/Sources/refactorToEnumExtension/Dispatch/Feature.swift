enum OutboundSignal { case go, hold }
extension OutboundSignal { var outboundIsGo: Bool { self == .go } }
func outboundMayProceed(_ signal: OutboundSignal) -> Bool { signal.outboundIsGo }

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
