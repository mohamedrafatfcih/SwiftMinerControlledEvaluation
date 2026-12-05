struct PrimaryCrate {
    var primaryUnits: Int
    var primaryWeight: Int
    init(units: Int) { let padded = units + 2; let weight = padded * 3; primaryUnits = padded; primaryWeight = weight }
}
func primaryMakeCrate(_ units: Int) -> PrimaryCrate { return PrimaryCrate(units: units) }

struct AlternateCrate { var alternateUnits: Int; var alternateWeight: Int }
func alternateMakeCrate(_ units: Int) -> AlternateCrate { let padded = units + 2; let weight = padded * 3; return AlternateCrate(alternateUnits: padded, alternateWeight: weight) }

// Coordinates are measured at the inner rail.
