enum InboundSignal { case go, hold }
func inboundMayProceed(_ signal: InboundSignal) -> Bool { signal == .go }
