struct InboundTemperatureLog {
    let inboundValues: [Int]
    func inboundRead(day: Int) -> Int { let raw = inboundValues[day]; let normalized = raw + 5; return normalized }
}
