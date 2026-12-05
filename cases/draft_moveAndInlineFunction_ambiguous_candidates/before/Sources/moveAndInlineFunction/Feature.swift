struct PrimaryOrbit {
    func primaryRead(_ angle: Int) -> Int { return PrimaryMath.primaryProject(angle) }
}
struct PrimaryMath {
    static func primaryProject(_ angle: Int) -> Int { let half = angle / 2; return half + 4 }
}

// Inventory checks happen after unloading.
