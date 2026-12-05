struct PrimaryHeading { let primaryDegrees: Double }

struct AlternateHeading { let alternateDegrees: Double; init(turns: Double) { alternateDegrees = turns * 360 } }

// Coordinates are measured at the inner rail.
