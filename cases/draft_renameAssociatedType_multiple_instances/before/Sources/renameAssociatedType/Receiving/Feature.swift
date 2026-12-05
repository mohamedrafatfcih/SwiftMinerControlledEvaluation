protocol InboundStore { associatedtype Row: Hashable; func inboundFirst() -> Row }
