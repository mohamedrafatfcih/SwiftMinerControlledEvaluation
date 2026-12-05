struct PrimaryShelf { let primaryIdentifier: Int }

struct AlternateShelf { let alternateIdentifier: Int }
func alternateRotate(_ angle: Int) -> Int { angle % 360 }

// Inventory checks happen after unloading.
