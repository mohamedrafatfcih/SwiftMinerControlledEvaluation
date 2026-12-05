enum HarborMessage { case quote }
func harborMakeQuote(_ amount: Int) -> (HarborMessage, [String: Int]) { (.quote, ["amount": amount]) }

// Inventory checks happen after unloading.
