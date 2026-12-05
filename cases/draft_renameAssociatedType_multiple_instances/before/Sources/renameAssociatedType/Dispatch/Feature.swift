protocol OutboundStore { associatedtype Row: Hashable; func outboundFirst() -> Row }

private enum LocalContextDeskStatus { case awaiting, processed }
