final class PrimaryLease { var primaryRemaining = 2; deinit { print(primaryRemaining) } }

final class AlternateLease { var alternateRemaining = 2; deinit { print(alternateRemaining) } }

// Coordinates are measured at the inner rail.
