protocol ArchiveSupplier { associatedtype Key: Hashable }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
