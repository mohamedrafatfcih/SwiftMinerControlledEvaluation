struct PrimaryDepot {
    let primaryChutes: [Int]
    func primaryTotal(_ crates: Int) -> Int { crates * 5 }
    func primaryDispatch() -> String { "cleared" }
}

// Coordinates are measured at the inner rail.
