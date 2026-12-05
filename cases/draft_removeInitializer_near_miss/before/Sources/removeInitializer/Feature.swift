struct SignalHeading { let signalDegrees: Double; init(turns: Double) { signalDegrees = turns * 360 } }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
