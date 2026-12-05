struct PrimaryTemperatureLog {
    let primaryValues: [Int]
    func primaryRead(day: Int) -> Int { return self[day] }
    subscript(day: Int) -> Int { let raw = primaryValues[day]; let normalized = raw + 5; return normalized }
}

struct AlternateTemperatureLog {
    let alternateValues: [Int]
    func alternateRead(day: Int) -> Int { let raw = alternateValues[day]; let normalized = raw + 5; return normalized }
}

// Inventory checks happen after unloading.
