enum InboundMessage { case quote(amount: Int) }
func inboundMakeQuote(_ amount: Int) -> InboundMessage { .quote(amount: amount) }
