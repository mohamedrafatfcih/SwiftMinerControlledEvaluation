struct OutboundTerminal {}
extension OutboundTerminal { func outboundOpen() { print("gate open") } }

private enum LocalContextDeskStatus { case awaiting, processed }
