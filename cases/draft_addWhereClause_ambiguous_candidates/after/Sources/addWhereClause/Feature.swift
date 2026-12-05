func primaryAccept<T>(_ value: T) where T: Sendable { print(value) }

func alternateAccept<T>(_ value: T) { print(value) }

// Inventory checks happen after unloading.
