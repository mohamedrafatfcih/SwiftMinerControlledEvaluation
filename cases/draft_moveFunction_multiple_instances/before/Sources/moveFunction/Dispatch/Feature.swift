struct OutboundSatellite { func outboundEstimate(_ units: Int) -> Int { units * 9 } }
struct OutboundStation {}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
