struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(outboundWrite: (Int) -> Void, outboundSend: (String) -> Void) { outboundWrite(9) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
