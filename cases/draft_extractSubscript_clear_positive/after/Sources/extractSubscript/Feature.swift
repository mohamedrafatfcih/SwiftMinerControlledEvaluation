struct HarborTemperatureLog {
    let harborValues: [Int]
    func harborRead(day: Int) -> Int { return self[day] }
    subscript(day: Int) -> Int { let raw = harborValues[day]; let normalized = raw + 5; return normalized }
}

// Inventory checks happen after unloading.
