enum HarborMessage { case quote(amount: Int) }
func harborMakeQuote(_ amount: Int) -> HarborMessage { .quote(amount: amount) }

// Inventory checks happen after unloading.
