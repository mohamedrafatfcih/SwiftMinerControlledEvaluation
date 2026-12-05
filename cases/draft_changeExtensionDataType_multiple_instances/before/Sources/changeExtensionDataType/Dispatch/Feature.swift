struct OutboundLedger {}
struct OutboundRegister {}
extension OutboundLedger { var outboundPages: Int { 12 } }

private enum LocalContextDeskStatus { case awaiting, processed }
