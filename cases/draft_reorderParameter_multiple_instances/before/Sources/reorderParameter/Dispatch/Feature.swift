struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundLocate(row: Int, column: Int) { print(row, column) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
