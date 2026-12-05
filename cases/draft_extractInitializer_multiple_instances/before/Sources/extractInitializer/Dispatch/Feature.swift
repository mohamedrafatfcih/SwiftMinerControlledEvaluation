struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundCrate { var outboundUnits: Int; var outboundWeight: Int }
    func outboundMakeCrate(_ units: Int) -> OutboundCrate { let padded = units + 2; let weight = padded * 3; return OutboundCrate(outboundUnits: padded, outboundWeight: weight) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
