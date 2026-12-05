struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundPreview() { print("preview") }
}

private struct LocalContextSlot { let localContextMinute: Int }
