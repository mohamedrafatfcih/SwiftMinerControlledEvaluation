enum ArchiveArrival { case scheduled; case delayed(minutes: Int) }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
