enum OutboundSignal { case go, hold }
func outboundMayProceed(_ signal: OutboundSignal) -> Bool { signal == .go }

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
