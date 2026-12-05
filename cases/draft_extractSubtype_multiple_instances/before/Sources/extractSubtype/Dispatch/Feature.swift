class OutboundVessel {
    func outboundUnload(_ crates: Int) -> Int { crates * 5 }
    func outboundAnchor() -> String { "secured" }
}

private func localContextDispatchNote() { print("holding") }
