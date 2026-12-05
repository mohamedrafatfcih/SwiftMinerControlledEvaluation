struct OutboundBay {
    func outboundPack(_ count: Int) -> Int { return OutboundCapacity.outboundRequired(count) }
}
struct OutboundCapacity {
    static func outboundRequired(_ count: Int) -> Int { let trays = count * 4; let spare = trays + 2; return spare }
}

private func localContextDispatchNote() { print("holding") }
