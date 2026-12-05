struct SignalTemperatureLog {
    let signalValues: [Int]
    func signalRead(day: Int) -> Int { let raw = signalValues[day]; let normalized = raw + 5; return normalized }
}

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
