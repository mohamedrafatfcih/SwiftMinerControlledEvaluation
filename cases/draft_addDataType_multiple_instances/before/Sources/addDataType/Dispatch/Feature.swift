struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundResolve() { let outboundDepth = 5; print(outboundDepth) }
}

private func localContextDispatchNote() { print("holding") }
