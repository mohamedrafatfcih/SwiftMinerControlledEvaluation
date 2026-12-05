class OutboundBase { func outboundEstimate(_ units: Int) -> Int { units * 9 } }
class OutboundLeaf: OutboundBase {}

private enum LocalContextDeskStatus { case awaiting, processed }
