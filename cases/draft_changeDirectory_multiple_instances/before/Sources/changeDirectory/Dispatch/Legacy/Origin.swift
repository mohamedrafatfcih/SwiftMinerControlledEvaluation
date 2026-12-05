struct OutboundLegacyAnchor { let outboundVersion: Int }
struct OutboundRoute { let outboundStops: [Int] }
enum OutboundPermit { case pending, issued }
