class PrimaryPlant {
    func primaryCapacity(_ rods: Int) -> Int { rods * 5 }
}
class PrimaryReactor: PrimaryPlant {
    func primaryStatus() -> String { "running" }
}

// Inventory checks happen after unloading.
