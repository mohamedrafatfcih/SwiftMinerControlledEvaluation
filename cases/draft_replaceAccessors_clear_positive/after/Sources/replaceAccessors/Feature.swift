struct HarborReading { var harborGauge = 4; var harborValue = 1{ didSet { print(oldValue) } } }

// Inventory checks happen after unloading.
