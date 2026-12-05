func inboundPrice(_ units: Int) -> Int { return inboundRate(units) }
func inboundRate(_ units: Int) -> Int { let base = units * 3; let fee = base + 1; return fee }
