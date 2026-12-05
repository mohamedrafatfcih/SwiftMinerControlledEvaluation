struct OutboundRegistryAnchor { let outboundRelease: Int }
protocol OutboundLoadable { func outboundLoad() -> Int }

private struct LocalContextSlot { let localContextMinute: Int }
