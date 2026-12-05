struct InboundLegacyAnchor { let inboundVersion: Int }
protocol InboundLoadable { func inboundLoad() -> Int }
