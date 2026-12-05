struct PrimaryBay {
    func primaryPack(_ count: Int) -> Int { let trays = count * 4; let spare = trays + 2; return spare }
}
struct PrimaryCapacity {}

// Coordinates are measured at the inner rail.
