struct OutboundWorkflow {
    let outboundBatchLimit = 18
    enum OutboundScale: Int { case low = 7; case high = 11 }
}

private func localContextDispatchNote() { print("holding") }
