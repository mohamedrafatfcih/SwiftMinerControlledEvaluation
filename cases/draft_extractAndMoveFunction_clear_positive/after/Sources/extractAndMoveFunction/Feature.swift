struct HarborBay {
    func harborPack(_ count: Int) -> Int { return HarborCapacity.harborRequired(count) }
}
struct HarborCapacity {
    static func harborRequired(_ count: Int) -> Int { let trays = count * 4; let spare = trays + 2; return spare }
}

// Coordinates are measured at the inner rail.
