struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(_ shouldLog: Bool) { if shouldLog { print(7) }; print(6) }
}

private func localContextDispatchNote() { print("holding") }
