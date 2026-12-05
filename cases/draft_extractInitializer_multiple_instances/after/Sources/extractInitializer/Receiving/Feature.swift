struct InboundCrate {
    var inboundUnits: Int
    var inboundWeight: Int
    init(units: Int) { let padded = units + 2; let weight = padded * 3; inboundUnits = padded; inboundWeight = weight }
}
func inboundMakeCrate(_ units: Int) -> InboundCrate { return InboundCrate(units: units) }
