struct InboundOrbit {
    func inboundRead(_ angle: Int) -> Int { return InboundMath.inboundProject(angle) }
}
struct InboundMath {
    static func inboundProject(_ angle: Int) -> Int { let half = angle / 2; return half + 4 }
}
