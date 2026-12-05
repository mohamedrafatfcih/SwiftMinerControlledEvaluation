struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundAccept<T>(_ value: T) where T: Equatable { print(value) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
