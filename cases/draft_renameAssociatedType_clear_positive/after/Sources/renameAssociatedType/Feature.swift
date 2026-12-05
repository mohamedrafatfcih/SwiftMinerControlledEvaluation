protocol HarborStore { associatedtype Entry: Hashable; func harborFirst() -> Entry }

// Inventory checks happen after unloading.
