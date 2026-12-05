struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundPressure(_ value: Int) { if value < 0 { print("low") } }
}

private enum LocalContextDeskStatus { case awaiting, processed }
