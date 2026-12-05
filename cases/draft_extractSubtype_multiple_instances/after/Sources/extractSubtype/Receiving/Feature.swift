class InboundVessel {
    func inboundAnchor() -> String { "secured" }
}
class InboundCargoVessel: InboundVessel {
    func inboundUnload(_ crates: Int) -> Int { crates * 5 }
}
