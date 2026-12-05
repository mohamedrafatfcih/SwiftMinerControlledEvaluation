struct SignalReading { var signalGauge = 4; var signalValue = 1 { didSet { print(signalGauge) } } }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
