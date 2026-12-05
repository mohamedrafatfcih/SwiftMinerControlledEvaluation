struct PrimaryDepot {
    func primaryDispatch() -> String { "cleared" }
}
struct PrimaryDepotRouting {
    let primaryChutes: [Int]
    func primaryTotal(_ crates: Int) -> Int { crates * 5 }
}

// Coordinates are measured at the inner rail.
