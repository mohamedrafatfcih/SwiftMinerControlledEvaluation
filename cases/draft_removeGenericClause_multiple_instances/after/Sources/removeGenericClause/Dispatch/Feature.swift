struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundToken(_ value: Int.Type) { print("token") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
