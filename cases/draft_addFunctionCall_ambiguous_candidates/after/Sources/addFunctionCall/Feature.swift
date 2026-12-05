func primaryWork(_ active: Bool, primaryAudit: (Int) -> Void) { if active { print("ready") }; primaryAudit(7); print(4) }

func alternateWork(_ active: Bool, alternateAudit: (Int) -> Void) { if active { print("ready") }; print(4) }

// Inventory checks happen after unloading.
