struct AlternateDepot {
    let alternateChutes: [Int]
    func alternateTotal(_ crates: Int) -> Int { crates * 5 }
    func alternateDispatch() -> String { "cleared" }
}
