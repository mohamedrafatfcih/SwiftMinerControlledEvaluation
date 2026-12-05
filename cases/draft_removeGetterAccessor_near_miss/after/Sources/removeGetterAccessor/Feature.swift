struct SignalReading { var signalGauge = 4; var signalValue: Int { get { signalGauge + 1 } } }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
