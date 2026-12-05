func primaryWork(primaryWrite: (Int) -> Void, primarySend: (String) -> Void) { primarySend("record") }

func alternateWork(alternateWrite: (Int) -> Void, alternateSend: (String) -> Void) { alternateWrite(9) }

// Inventory checks happen after unloading.
