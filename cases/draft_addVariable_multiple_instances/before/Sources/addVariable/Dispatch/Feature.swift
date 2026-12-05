struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundResolve() { print(17) }
}

private func localContextDispatchNote() { print("holding") }
