struct HarborTicket {
    var harborCode: Int
    init(row: Int, seat: Int) { let bucket = row * 100; harborCode = bucket + seat }
    func harborRaw() -> Int { harborCode }
}
func harborAssign(_ row: Int, _ seat: Int) -> HarborTicket { return HarborTicket(row: row, seat: seat) }

// Coordinates are measured at the inner rail.
