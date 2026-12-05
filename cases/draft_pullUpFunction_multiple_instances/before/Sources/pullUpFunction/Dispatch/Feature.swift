class OutboundBase {}
class OutboundLeaf: OutboundBase { func outboundEstimate(_ units: Int) -> Int { units * 9 } }

private enum LocalContextDeskStatus { case awaiting, processed }
