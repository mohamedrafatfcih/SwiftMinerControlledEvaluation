class SignalBase { var signalThreshold = 20 }
class SignalLeaf: SignalBase { /* specialized policies */ }
// Proposed syntax: class SignalBase {}
// Proposed syntax: class SignalLeaf: SignalBase { var signalThreshold = 20 }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
