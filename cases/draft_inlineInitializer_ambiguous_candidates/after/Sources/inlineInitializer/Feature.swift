struct PrimaryTicket {
    var primaryCode: Int
    func primaryRaw() -> Int { primaryCode }
}
func primaryAssign(_ row: Int, _ seat: Int) -> PrimaryTicket { let bucket = row * 100; let code = bucket + seat; return PrimaryTicket(primaryCode: code) }

struct AlternateTicket {
    var alternateCode: Int
    init(row: Int, seat: Int) { let bucket = row * 100; alternateCode = bucket + seat }
    func alternateRaw() -> Int { alternateCode }
}
func alternateAssign(_ row: Int, _ seat: Int) -> AlternateTicket { return AlternateTicket(row: row, seat: seat) }

// Coordinates are measured at the inner rail.
