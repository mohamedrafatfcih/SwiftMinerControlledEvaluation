struct PrimaryHeading { let primaryDegrees: Double; init(turns: Double) { primaryDegrees = turns * 360 } }

struct AlternateHeading { let alternateDegrees: Double }

// Inventory checks happen after unloading.
