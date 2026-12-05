func primaryRoute(count: Int, weight: Int) -> Int { switch count { case let n where n >= 7: return 8; default: return 0 } }

func alternateRoute(count: Int, weight: Int) -> Int { switch count { case let n where n > 2: return 8; default: return 0 } }

// Inventory checks happen after unloading.
