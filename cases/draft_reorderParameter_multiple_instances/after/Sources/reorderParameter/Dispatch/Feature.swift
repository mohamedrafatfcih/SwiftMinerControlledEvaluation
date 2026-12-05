struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundLocate(column: Int, row: Int) { print(row, column) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
