struct OutboundWorkflow {
    let outboundBatchLimit = 18
    final class OutboundReservation { let outboundTicket = 2; deinit { print(outboundTicket) } }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
