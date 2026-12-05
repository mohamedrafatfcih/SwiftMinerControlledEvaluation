enum PrimaryMessage { case quote(amount: Int) }
func primaryMakeQuote(_ amount: Int) -> PrimaryMessage { .quote(amount: amount) }

// Inventory checks happen after unloading.
