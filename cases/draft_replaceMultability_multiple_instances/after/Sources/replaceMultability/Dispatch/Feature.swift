struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundResolve() { var outboundDepth = 5; print(outboundDepth) }
}

private func localContextDispatchNote() { print("holding") }
