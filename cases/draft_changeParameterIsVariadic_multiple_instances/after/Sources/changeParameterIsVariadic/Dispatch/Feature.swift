struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundJoin(_ tags: String...) { print("catalog") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
