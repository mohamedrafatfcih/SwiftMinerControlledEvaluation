protocol OutboundStore { associatedtype Entry: Hashable; func outboundFirst() -> Entry }

private enum LocalContextDeskStatus { case awaiting, processed }
