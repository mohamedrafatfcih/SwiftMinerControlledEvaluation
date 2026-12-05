struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundCrate {
        var outboundUnits: Int
        var outboundWeight: Int
        init(units: Int) { let padded = units + 2; let weight = padded * 3; outboundUnits = padded; outboundWeight = weight }
    }
    func outboundMakeCrate(_ units: Int) -> OutboundCrate { return OutboundCrate(units: units) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
