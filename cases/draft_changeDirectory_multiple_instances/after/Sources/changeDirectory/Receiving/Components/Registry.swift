struct InboundRegistryAnchor { let inboundRelease: Int }
struct InboundRoute { let inboundStops: [Int] }
enum InboundPermit { case pending, issued }
