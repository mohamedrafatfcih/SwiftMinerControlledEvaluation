protocol PrimaryStore { associatedtype Row: Hashable; func primaryFirst() -> Row }

// Inventory checks happen after unloading.
