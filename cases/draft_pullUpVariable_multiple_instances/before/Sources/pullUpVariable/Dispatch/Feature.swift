class OutboundBase {}
class OutboundLeaf: OutboundBase { var outboundThreshold = 20 }

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
