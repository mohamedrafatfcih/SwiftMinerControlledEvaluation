enum OutboundMessage { case quote }
func outboundMakeQuote(_ amount: Int) -> (OutboundMessage, [String: Int]) { (.quote, ["amount": amount]) }

private enum LocalContextDeskStatus { case awaiting, processed }
