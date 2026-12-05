func primaryLoad(_ value: Int?) -> Int { guard let cargo = value else { return 4 }; return cargo + 4 }

func alternateLoad(_ value: Int?) -> Int { let cargo = value!; return cargo + 4 }

// Inventory checks happen after unloading.
