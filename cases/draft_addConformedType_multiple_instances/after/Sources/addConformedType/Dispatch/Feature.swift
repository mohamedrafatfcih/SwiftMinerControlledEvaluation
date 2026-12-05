struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundGauge: Equatable, Hashable { let outboundLevel: Int }
}

private struct LocalContextSlot { let localContextMinute: Int }
