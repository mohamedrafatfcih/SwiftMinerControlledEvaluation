func inboundCost(_ seats: Int) -> Int { return inboundFee(seats) }
func inboundFee(_ seats: Int) -> Int { let doubled = seats * 2; let fee = doubled + 9; return fee }
