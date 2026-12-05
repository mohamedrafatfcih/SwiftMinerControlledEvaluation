struct HarborDepot {
    func harborDispatch() -> String { "cleared" }
}
struct HarborDepotRouting {
    let harborChutes: [Int]
    func harborTotal(_ crates: Int) -> Int { crates * 5 }
}

// Coordinates are measured at the inner rail.
