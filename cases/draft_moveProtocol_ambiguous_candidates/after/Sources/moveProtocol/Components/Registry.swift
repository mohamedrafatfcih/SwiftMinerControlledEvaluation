struct PrimaryRegistryAnchor { let primaryRelease: Int }
protocol PrimaryLoadable { func primaryLoad() -> Int }

// Inventory checks happen after unloading.
