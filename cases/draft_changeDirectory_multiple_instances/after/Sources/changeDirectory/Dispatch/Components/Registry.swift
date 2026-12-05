struct OutboundRegistryAnchor { let outboundRelease: Int }
struct OutboundRoute { let outboundStops: [Int] }
enum OutboundPermit { case pending, issued }

private struct LocalContextSlot { let localContextMinute: Int }
