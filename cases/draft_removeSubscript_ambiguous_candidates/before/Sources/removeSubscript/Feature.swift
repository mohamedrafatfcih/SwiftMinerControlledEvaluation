struct PrimarySeries { let primarySamples: [Int]; subscript(index: Int) -> Int { primarySamples[index] } }

struct AlternateSeries { let alternateSamples: [Int]; subscript(index: Int) -> Int { alternateSamples[index] } }

// Coordinates are measured at the inner rail.
