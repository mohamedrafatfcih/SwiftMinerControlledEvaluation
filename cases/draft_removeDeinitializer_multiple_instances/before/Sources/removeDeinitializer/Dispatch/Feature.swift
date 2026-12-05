struct OutboundWorkflow {
    let outboundBatchLimit = 18
    final class OutboundLease { var outboundRemaining = 2; deinit { print(outboundRemaining) } }
}

private func localContextDispatchNote() { print("holding") }
