typealias SignalHistogram = [String: UInt8 /* count */]
// Proposed syntax: typealias SignalHistogram = [String: UInt16]

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
