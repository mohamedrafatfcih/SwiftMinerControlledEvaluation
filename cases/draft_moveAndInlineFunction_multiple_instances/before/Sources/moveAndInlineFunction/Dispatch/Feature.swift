struct OutboundOrbit {
    func outboundRead(_ angle: Int) -> Int { return OutboundMath.outboundProject(angle) }
}
struct OutboundMath {
    static func outboundProject(_ angle: Int) -> Int { let half = angle / 2; return half + 4 }
}

private struct LocalContextSlot { let localContextMinute: Int }
