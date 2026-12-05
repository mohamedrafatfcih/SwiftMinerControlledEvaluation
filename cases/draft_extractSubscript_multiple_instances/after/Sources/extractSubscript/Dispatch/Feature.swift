struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundTemperatureLog {
        let outboundValues: [Int]
        func outboundRead(day: Int) -> Int { return self[day] }
        subscript(day: Int) -> Int { let raw = outboundValues[day]; let normalized = raw + 5; return normalized }
    }
}

private struct LocalContextSlot { let localContextMinute: Int }
