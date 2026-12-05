struct PrimaryReading { var primaryGauge = 4; var primaryValue = 1{ willSet { print(newValue) } } }

struct AlternateReading { var alternateGauge = 4; var alternateValue = 1{ willSet { print(newValue) } } }

// Inventory checks happen after unloading.
