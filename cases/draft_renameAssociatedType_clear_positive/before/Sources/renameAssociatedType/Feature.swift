protocol HarborStore { associatedtype Row: Hashable; func harborFirst() -> Row }

// Inventory checks happen after unloading.
