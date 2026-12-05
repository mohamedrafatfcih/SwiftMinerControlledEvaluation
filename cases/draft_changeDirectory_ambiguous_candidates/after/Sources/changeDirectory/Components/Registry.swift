struct PrimaryRegistryAnchor { let primaryRelease: Int }
struct PrimaryRoute { let primaryStops: [Int] }
enum PrimaryPermit { case pending, issued }

// Inventory checks happen after unloading.
