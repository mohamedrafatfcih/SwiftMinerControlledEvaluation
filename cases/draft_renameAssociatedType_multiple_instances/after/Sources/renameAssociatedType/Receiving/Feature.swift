protocol InboundStore { associatedtype Entry: Hashable; func inboundFirst() -> Entry }
