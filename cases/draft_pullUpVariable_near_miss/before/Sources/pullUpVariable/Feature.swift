class SignalBase {}
class SignalLeaf: SignalBase { var signalThreshold = 20 }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
