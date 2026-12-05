protocol PrimaryStore { associatedtype Entry: Hashable; func primaryFirst() -> Entry }

// Inventory checks happen after unloading.
