struct OutboundLedger {}
struct OutboundRegister {}
extension OutboundRegister { var outboundPages: Int { 12 } }

private enum LocalContextDeskStatus { case awaiting, processed }
