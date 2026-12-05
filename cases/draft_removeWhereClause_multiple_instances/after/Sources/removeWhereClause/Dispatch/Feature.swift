struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundAccept<T>(_ value: T) { print(value) }
}

private func localContextDispatchNote() { print("holding") }
