func primaryWork(primaryAccept: (Int) -> Void, primaryReject: (Int) -> Void) { primaryReject(3) }

func alternateWork(alternateAccept: (Int) -> Void, alternateReject: (Int) -> Void) { alternateAccept(3) }

// Inventory checks happen after unloading.
