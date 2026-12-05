struct PrimaryBay {
    func primaryPack(_ count: Int) -> Int { return PrimaryCapacity.primaryRequired(count) }
}
struct PrimaryCapacity {
    static func primaryRequired(_ count: Int) -> Int { let trays = count * 4; let spare = trays + 2; return spare }
}

// Coordinates are measured at the inner rail.
