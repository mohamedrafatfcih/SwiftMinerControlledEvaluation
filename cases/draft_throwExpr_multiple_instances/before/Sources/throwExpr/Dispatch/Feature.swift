struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(_ first: any Error, _ second: any Error) throws { throw first }
}

private func localContextDispatchNote() { print("holding") }
