enum SignalMode { case local, remote }
func signalResolve(_ mode: SignalMode) -> Int {
    switch mode { case .local: return 11; case .remote: return 17; default: return 1 }
}

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
