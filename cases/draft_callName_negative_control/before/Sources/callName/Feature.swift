func archiveWork(archiveAccept: (Int) -> Void, archiveReject: (Int) -> Void) { archiveAccept(3) }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
