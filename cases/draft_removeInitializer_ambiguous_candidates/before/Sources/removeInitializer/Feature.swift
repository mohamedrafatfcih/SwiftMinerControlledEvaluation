struct PrimaryHeading { let primaryDegrees: Double; init(turns: Double) { primaryDegrees = turns * 360 } }

struct AlternateHeading { let alternateDegrees: Double; init(turns: Double) { alternateDegrees = turns * 360 } }

// Coordinates are measured at the inner rail.
