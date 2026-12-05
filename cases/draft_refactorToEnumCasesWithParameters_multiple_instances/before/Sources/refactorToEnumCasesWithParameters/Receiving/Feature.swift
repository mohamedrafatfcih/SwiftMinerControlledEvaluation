enum InboundMessage { case quote }
func inboundMakeQuote(_ amount: Int) -> (InboundMessage, [String: Int]) { (.quote, ["amount": amount]) }
