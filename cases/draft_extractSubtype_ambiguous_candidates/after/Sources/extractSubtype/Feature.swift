class PrimaryVessel {
    func primaryAnchor() -> String { "secured" }
}
class PrimaryCargoVessel: PrimaryVessel {
    func primaryUnload(_ crates: Int) -> Int { crates * 5 }
}

// Coordinates are measured at the inner rail.
