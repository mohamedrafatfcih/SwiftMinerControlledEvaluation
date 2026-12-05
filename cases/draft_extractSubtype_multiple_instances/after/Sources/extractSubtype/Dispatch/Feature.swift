class OutboundVessel {
    func outboundAnchor() -> String { "secured" }
}
class OutboundCargoVessel: OutboundVessel {
    func outboundUnload(_ crates: Int) -> Int { crates * 5 }
}

private func localContextDispatchNote() { print("holding") }
