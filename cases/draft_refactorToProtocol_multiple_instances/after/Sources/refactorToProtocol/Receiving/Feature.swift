protocol InboundNetPrice { func inboundNet() -> Int }
struct InboundPrice: InboundNetPrice { func inboundNet() -> Int { 31 } }
