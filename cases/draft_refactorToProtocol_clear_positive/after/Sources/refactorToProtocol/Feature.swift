protocol HarborNetPrice { func harborNet() -> Int }
struct HarborPrice: HarborNetPrice { func harborNet() -> Int { 31 } }

// Inventory checks happen after unloading.
