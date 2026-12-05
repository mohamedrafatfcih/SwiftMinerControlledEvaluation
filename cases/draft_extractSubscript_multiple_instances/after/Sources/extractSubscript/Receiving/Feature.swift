struct InboundTemperatureLog {
    let inboundValues: [Int]
    func inboundRead(day: Int) -> Int { return self[day] }
    subscript(day: Int) -> Int { let raw = inboundValues[day]; let normalized = raw + 5; return normalized }
}
