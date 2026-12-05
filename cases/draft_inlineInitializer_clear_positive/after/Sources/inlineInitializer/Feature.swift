struct HarborTicket {
    var harborCode: Int
    func harborRaw() -> Int { harborCode }
}
func harborAssign(_ row: Int, _ seat: Int) -> HarborTicket { let bucket = row * 100; let code = bucket + seat; return HarborTicket(harborCode: code) }

// Coordinates are measured at the inner rail.
