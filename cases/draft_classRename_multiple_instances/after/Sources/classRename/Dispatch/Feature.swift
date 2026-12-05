struct OutboundWorkflow {
    let outboundBatchLimit = 18
    final class OutboundTransect { var marker = 1 }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
