class SignalBase { /* inherited policies */ }
class SignalLeaf: SignalBase { var signalThreshold = 20 }
// Proposed syntax: class SignalBase { var signalThreshold = 20 }
// Proposed syntax: class SignalLeaf: SignalBase {}

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
