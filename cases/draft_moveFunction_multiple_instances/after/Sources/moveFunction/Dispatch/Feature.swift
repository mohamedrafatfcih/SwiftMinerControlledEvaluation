struct OutboundSatellite {}
struct OutboundStation { func outboundEstimate(_ units: Int) -> Int { units * 9 } }

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
