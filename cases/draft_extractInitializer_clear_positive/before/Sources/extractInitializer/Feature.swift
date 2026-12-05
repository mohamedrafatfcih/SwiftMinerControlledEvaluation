struct HarborCrate { var harborUnits: Int; var harborWeight: Int }
func harborMakeCrate(_ units: Int) -> HarborCrate { let padded = units + 2; let weight = padded * 3; return HarborCrate(harborUnits: padded, harborWeight: weight) }

// Coordinates are measured at the inner rail.
