struct PrimaryTicket {
    var primaryCode: Int
    init(row: Int, seat: Int) { let bucket = row * 100; primaryCode = bucket + seat }
    func primaryRaw() -> Int { primaryCode }
}
func primaryAssign(_ row: Int, _ seat: Int) -> PrimaryTicket { return PrimaryTicket(row: row, seat: seat) }

struct AlternateTicket {
    var alternateCode: Int
    init(row: Int, seat: Int) { let bucket = row * 100; alternateCode = bucket + seat }
    func alternateRaw() -> Int { alternateCode }
}
func alternateAssign(_ row: Int, _ seat: Int) -> AlternateTicket { return AlternateTicket(row: row, seat: seat) }

// Coordinates are measured at the inner rail.
