class HarborVessel {
    func harborAnchor() -> String { "secured" }
}
class HarborCargoVessel: HarborVessel {
    func harborUnload(_ crates: Int) -> Int { crates * 5 }
}

// Coordinates are measured at the inner rail.
