enum AlternateMessage { case quote }
func alternateMakeQuote(_ amount: Int) -> (AlternateMessage, [String: Int]) { (.quote, ["amount": amount]) }
