struct OutboundBay {
    func outboundPack(_ count: Int) -> Int { let trays = count * 4; let spare = trays + 2; return spare }
}
struct OutboundCapacity {}

private func localContextDispatchNote() { print("holding") }
