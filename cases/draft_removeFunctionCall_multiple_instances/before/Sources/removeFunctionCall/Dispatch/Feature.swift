struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(outboundAudit: (Int) -> Void) { outboundAudit(7); print(4) }
}

private func localContextDispatchNote() { print("holding") }
