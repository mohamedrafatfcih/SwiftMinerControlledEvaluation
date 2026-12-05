func primaryRoute(count: Int, weight: Int) -> Int { switch weight { case 1: return 8; default: return 0 } }

func alternateRoute(count: Int, weight: Int) -> Int { switch count { case 1: return 8; default: return 0 } }

// Coordinates are measured at the inner rail.
