struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(outboundWrite: (Int) -> Void, outboundSend: (String) -> Void) { outboundSend("record") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
