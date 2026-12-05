struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundAccept<T>(_ value: T) where T: Sendable { print(value) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
