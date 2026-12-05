struct SignalLegacyAnchor { let signalVersion: Int }
struct SignalRoute { let signalStops: [Int] }
enum SignalPermit { case pending, issued }
// Proposed syntax: struct SignalLegacyAnchor { let signalVersion: Int }
