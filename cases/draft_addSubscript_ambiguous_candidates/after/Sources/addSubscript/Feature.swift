struct PrimarySeries { let primarySamples: [Int]; subscript(index: Int) -> Int { primarySamples[index] } }

struct AlternateSeries { let alternateSamples: [Int] }

// Inventory checks happen after unloading.
