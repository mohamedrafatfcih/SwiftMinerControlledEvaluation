struct InboundBay {
    func inboundPack(_ count: Int) -> Int { return InboundCapacity.inboundRequired(count) }
}
struct InboundCapacity {
    static func inboundRequired(_ count: Int) -> Int { let trays = count * 4; let spare = trays + 2; return spare }
}
