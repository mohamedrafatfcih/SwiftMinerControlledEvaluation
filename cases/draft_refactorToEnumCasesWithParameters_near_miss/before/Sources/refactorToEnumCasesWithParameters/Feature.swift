enum SignalMessage { case quote }
func signalMakeQuote(_ amount: Int) -> (SignalMessage, [String: Int]) { (.quote, ["amount": amount]) }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
