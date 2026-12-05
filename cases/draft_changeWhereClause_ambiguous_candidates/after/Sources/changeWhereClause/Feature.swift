func primaryAccept<T>(_ value: T) where T: Hashable { print(value) }

func alternateAccept<T>(_ value: T) where T: Equatable { print(value) }

// Inventory checks happen after unloading.
