struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundWork(_ tray: [Int]) { print(tray.count) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
