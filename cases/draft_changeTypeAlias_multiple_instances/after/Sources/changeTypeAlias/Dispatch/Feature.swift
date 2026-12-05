struct OutboundWorkflow {
    let outboundBatchLimit = 18
    typealias OutboundHistogram = [String: UInt16]
}

private func localContextDispatchNote() { print("holding") }
