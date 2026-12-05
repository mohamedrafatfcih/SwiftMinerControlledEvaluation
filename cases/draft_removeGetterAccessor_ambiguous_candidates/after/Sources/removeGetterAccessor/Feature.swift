struct PrimaryReading { var primaryGauge = 4; var primaryValue: Int { primaryGauge } }

struct AlternateReading { var alternateGauge = 4; var alternateValue: Int { get { alternateGauge } } }

// Coordinates are measured at the inner rail.
