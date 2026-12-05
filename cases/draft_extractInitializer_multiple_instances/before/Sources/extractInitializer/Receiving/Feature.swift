struct InboundCrate { var inboundUnits: Int; var inboundWeight: Int }
func inboundMakeCrate(_ units: Int) -> InboundCrate { let padded = units + 2; let weight = padded * 3; return InboundCrate(inboundUnits: padded, inboundWeight: weight) }
