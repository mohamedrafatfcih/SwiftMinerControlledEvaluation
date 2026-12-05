class SignalBase { var signalThreshold = 20 }
class SignalLeaf: SignalBase {}

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
