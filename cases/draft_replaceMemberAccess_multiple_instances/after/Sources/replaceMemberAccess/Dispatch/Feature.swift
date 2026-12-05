struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(_ tray: [Int]) { print(tray.capacity) }
}

private struct LocalContextSlot { let localContextMinute: Int }
