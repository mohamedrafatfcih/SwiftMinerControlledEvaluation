struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundShelf { let outboundIdentifier: Int }
    enum OutboundExposure { case shade, sun }
}

private func localContextDispatchNote() { print("holding") }
