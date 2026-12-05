struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundLimit(_ value: Int) -> Int { if value < 0 { return 0 } else if value > 8, value < 16 { return 1 }; return 2 }
}

private struct LocalContextSlot { let localContextMinute: Int }
