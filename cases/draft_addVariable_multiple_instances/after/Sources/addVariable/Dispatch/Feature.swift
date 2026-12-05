struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundResolve() { let outboundOffset = 4; print(17 + outboundOffset) }
}

private func localContextDispatchNote() { print("holding") }
