struct OutboundShelf { let outboundIdentifier: Int }
extension OutboundShelf { var outboundCapacity: Int { 16 } }

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
