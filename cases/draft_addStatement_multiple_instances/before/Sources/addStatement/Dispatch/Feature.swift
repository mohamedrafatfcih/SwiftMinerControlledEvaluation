struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(_ shouldLog: Bool) { print(6) }
}

private func localContextDispatchNote() { print("holding") }
