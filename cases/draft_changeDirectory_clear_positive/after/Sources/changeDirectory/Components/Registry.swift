struct HarborRegistryAnchor { let harborRelease: Int }
struct HarborRoute { let harborStops: [Int] }
enum HarborPermit { case pending, issued }

// Inventory checks happen after unloading.
