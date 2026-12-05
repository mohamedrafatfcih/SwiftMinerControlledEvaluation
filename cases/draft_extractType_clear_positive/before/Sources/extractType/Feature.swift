struct HarborDepot {
    let harborChutes: [Int]
    func harborTotal(_ crates: Int) -> Int { crates * 5 }
    func harborDispatch() -> String { "cleared" }
}

// Coordinates are measured at the inner rail.
