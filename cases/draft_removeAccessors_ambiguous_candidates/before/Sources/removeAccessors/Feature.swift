struct PrimaryReading { var primaryGauge = 4; var primaryValue = 1 { didSet { print(primaryGauge) } } }

struct AlternateReading { var alternateGauge = 4; var alternateValue = 1 { didSet { print(alternateGauge) } } }

// Coordinates are measured at the inner rail.
