struct OutboundWorkflow {
    let outboundBatchLimit = 18
    typealias OutboundHistogram = [String: UInt8]
}

private func localContextDispatchNote() { print("holding") }
