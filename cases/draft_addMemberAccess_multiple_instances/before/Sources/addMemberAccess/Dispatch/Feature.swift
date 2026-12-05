struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(_ tray: [Int]) { print(tray) }
}

private struct LocalContextSlot { let localContextMinute: Int }
