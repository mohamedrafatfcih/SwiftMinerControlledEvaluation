struct SignalSeries { let signalSamples: [Int]; subscript(index: Int) -> Int { signalSamples[index] /* seconds */ } }
// Proposed syntax: struct SignalSeries { let signalSamples: [Int] }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
