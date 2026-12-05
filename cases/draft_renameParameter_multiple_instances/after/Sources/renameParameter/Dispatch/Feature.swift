struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundShip(_ shipment: String) { print(shipment) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
