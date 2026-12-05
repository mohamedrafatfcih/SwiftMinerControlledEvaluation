final class PrimaryLease { var primaryRemaining = 2; deinit { print(primaryRemaining) } }

final class AlternateLease { var alternateRemaining = 2 }

// Inventory checks happen after unloading.
