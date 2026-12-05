enum PrimaryLanding { case scheduled; case delayed(minutes: Int) }

enum AlternateArrival { case scheduled; case delayed(minutes: Int) }

// Inventory checks happen after unloading.
