struct HarborOrbit {
    func harborRead(_ angle: Int) -> Int { return HarborMath.harborProject(angle) }
}
struct HarborMath {
    static func harborProject(_ angle: Int) -> Int { let half = angle / 2; return half + 4 }
}

// Inventory checks happen after unloading.
