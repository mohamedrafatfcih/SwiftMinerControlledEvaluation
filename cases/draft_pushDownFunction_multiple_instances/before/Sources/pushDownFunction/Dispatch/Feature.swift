class OutboundBase { func outboundEstimate(_ units: Int) -> Int { units * 9 } }
class OutboundLeaf: OutboundBase {}

private struct LocalContextSlot { let localContextMinute: Int }
