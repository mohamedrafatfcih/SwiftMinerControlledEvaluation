enum OutboundMessage { case quote(amount: Int) }
func outboundMakeQuote(_ amount: Int) -> OutboundMessage { .quote(amount: amount) }

private enum LocalContextDeskStatus { case awaiting, processed }
