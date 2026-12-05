class SignalReactor {
    func signalCapacity(_ rods: Int) -> Int { rods * 5 }
    func signalStatus() -> String { "running" }
}

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
