enum PrimaryMessage { case quote }
func primaryMakeQuote(_ amount: Int) -> (PrimaryMessage, [String: Int]) { (.quote, ["amount": amount]) }

// Inventory checks happen after unloading.
