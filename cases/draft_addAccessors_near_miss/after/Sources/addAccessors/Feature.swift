struct SignalReading { var signalGauge = 4; var signalValue = 1 /* sampled hourly */ }
// Proposed syntax: struct SignalReading { var signalGauge = 4; var signalValue = 1 { didSet { print(signalGauge) } } }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
