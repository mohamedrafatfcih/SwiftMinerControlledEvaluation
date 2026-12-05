struct AlternateOrbit {
    func alternateRead(_ angle: Int) -> Int { return AlternateMath.alternateProject(angle) }
}
struct AlternateMath {
    static func alternateProject(_ angle: Int) -> Int { let half = angle / 2; return half + 4 }
}
