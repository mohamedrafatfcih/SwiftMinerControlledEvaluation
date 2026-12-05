struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundShelf { let outboundIdentifier: Int }
    func outboundRotate(_ angle: Int) -> Int { angle % 360 }
}

private struct LocalContextSlot { let localContextMinute: Int }
