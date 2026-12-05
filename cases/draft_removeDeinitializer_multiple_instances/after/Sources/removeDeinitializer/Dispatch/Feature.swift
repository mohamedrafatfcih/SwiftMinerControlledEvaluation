struct OutboundWorkflow {
    let outboundBatchLimit = 18
    final class OutboundLease { var outboundRemaining = 2 }
}

private func localContextDispatchNote() { print("holding") }
