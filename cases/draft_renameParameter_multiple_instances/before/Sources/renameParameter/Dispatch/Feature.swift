struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundShip(_ parcel: String) { print(parcel) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
