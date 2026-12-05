struct InboundLegacyAnchor { let inboundVersion: Int }
struct InboundRoute { let inboundStops: [Int] }
enum InboundPermit { case pending, issued }
