class OutboundBase { var outboundThreshold = 20 }
class OutboundLeaf: OutboundBase {}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
