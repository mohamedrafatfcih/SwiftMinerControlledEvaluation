struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(outboundAudit: (Int) -> Void) { print(4) }
}

private func localContextDispatchNote() { print("holding") }
