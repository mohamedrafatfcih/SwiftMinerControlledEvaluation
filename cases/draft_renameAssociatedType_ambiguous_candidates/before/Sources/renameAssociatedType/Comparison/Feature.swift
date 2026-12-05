protocol AlternateStore { associatedtype Row: Hashable; func alternateFirst() -> Row }
