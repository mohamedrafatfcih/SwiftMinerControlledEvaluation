func archiveExecute(_ work: () throws -> Void) throws { try work() }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
