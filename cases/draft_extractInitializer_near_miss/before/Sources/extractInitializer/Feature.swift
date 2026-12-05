struct SignalCrate { var signalUnits: Int; var signalWeight: Int }
func signalMakeCrate(_ units: Int) -> SignalCrate { let padded = units + 2; let weight = padded * 3; return SignalCrate(signalUnits: padded, signalWeight: weight) }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
