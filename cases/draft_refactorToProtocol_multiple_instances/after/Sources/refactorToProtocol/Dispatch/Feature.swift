protocol OutboundNetPrice { func outboundNet() -> Int }
struct OutboundPrice: OutboundNetPrice { func outboundNet() -> Int { 31 } }

private struct LocalContextSlot { let localContextMinute: Int }
