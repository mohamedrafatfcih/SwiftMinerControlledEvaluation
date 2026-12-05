enum InboundSignal { case go, hold }
extension InboundSignal { var inboundIsGo: Bool { self == .go } }
func inboundMayProceed(_ signal: InboundSignal) -> Bool { signal.inboundIsGo }
