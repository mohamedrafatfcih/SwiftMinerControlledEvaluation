struct HarborCrate {
    var harborUnits: Int
    var harborWeight: Int
    init(units: Int) { let padded = units + 2; let weight = padded * 3; harborUnits = padded; harborWeight = weight }
}
func harborMakeCrate(_ units: Int) -> HarborCrate { return HarborCrate(units: units) }

// Coordinates are measured at the inner rail.
