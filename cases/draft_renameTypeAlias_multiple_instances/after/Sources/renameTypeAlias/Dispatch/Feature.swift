struct OutboundWorkflow {
    let outboundBatchLimit = 18
    typealias OutboundCoordinate = (row: Int, column: Int)
}

private func localContextDispatchNote() { print("holding") }
