struct OutboundShelf { let outboundIdentifier: Int }
protocol OutboundReadable { var outboundText: String { get } }

private enum LocalContextDeskStatus { case awaiting, processed }
