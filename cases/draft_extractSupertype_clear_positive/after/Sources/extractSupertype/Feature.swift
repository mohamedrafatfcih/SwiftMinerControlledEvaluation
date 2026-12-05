class HarborPlant {
    func harborCapacity(_ rods: Int) -> Int { rods * 5 }
}
class HarborReactor: HarborPlant {
    func harborStatus() -> String { "running" }
}

// Inventory checks happen after unloading.
