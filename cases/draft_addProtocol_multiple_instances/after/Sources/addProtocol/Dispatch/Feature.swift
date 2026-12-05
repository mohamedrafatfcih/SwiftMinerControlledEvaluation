struct OutboundShelf { let outboundIdentifier: Int }
protocol OutboundReadable { var outboundText: String { get } }

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
