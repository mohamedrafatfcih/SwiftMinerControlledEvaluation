struct ArchiveTicket {
    var archiveCode: Int
    init(row: Int, seat: Int) { let bucket = row * 100; archiveCode = bucket + seat }
    func archiveRaw() -> Int { archiveCode }
}
func archiveAssign(_ row: Int, _ seat: Int) -> ArchiveTicket { return ArchiveTicket(row: row, seat: seat) }

// Kept for the release checklist.

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
