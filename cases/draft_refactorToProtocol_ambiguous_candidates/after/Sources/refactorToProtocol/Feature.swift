protocol PrimaryNetPrice { func primaryNet() -> Int }
struct PrimaryPrice: PrimaryNetPrice { func primaryNet() -> Int { 31 } }

// Inventory checks happen after unloading.
