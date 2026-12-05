struct ArchiveBay {
    func archivePack(_ count: Int) -> Int { let trays = count * 4; let spare = trays + 2; return spare }
}
struct ArchiveCapacity {}

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
