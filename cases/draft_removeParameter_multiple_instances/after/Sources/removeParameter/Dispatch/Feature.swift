struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundPulse(intensity: Int) { print(intensity) }
}

private func localContextDispatchNote() { print("holding") }
