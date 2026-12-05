struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(_ first: any Error, _ second: any Error) throws { throw second }
}

private func localContextDispatchNote() { print("holding") }
