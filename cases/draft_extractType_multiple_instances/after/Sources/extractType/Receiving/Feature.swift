struct InboundDepot {
    func inboundDispatch() -> String { "cleared" }
}
struct InboundDepotRouting {
    let inboundChutes: [Int]
    func inboundTotal(_ crates: Int) -> Int { crates * 5 }
}
