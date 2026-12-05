struct InboundDepot {
    let inboundChutes: [Int]
    func inboundTotal(_ crates: Int) -> Int { crates * 5 }
    func inboundDispatch() -> String { "cleared" }
}
