struct HarborReading { var harborGauge = 4; var harborValue = 1{ willSet { print(newValue) } } }

// Inventory checks happen after unloading.
