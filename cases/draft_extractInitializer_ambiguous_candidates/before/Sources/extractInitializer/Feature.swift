struct PrimaryCrate { var primaryUnits: Int; var primaryWeight: Int }
func primaryMakeCrate(_ units: Int) -> PrimaryCrate { let padded = units + 2; let weight = padded * 3; return PrimaryCrate(primaryUnits: padded, primaryWeight: weight) }

struct AlternateCrate { var alternateUnits: Int; var alternateWeight: Int }
func alternateMakeCrate(_ units: Int) -> AlternateCrate { let padded = units + 2; let weight = padded * 3; return AlternateCrate(alternateUnits: padded, alternateWeight: weight) }

// Coordinates are measured at the inner rail.
