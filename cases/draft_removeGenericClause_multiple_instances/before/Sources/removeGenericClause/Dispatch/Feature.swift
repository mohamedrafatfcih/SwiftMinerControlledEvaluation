struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundToken<T>(_ value: T.Type) { print("token") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
