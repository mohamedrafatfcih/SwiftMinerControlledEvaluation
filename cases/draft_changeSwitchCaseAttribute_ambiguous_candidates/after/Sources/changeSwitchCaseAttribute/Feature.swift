enum PrimaryMode { case local, remote }
func primaryResolve(_ mode: PrimaryMode) -> Int {
    switch mode { case .local: return 11; case .remote: return 17; @unknown default: return 0 }
}

enum AlternateMode { case local, remote }
func alternateResolve(_ mode: AlternateMode) -> Int {
    switch mode { case .local: return 11; case .remote: return 17; default: return 0 }
}

// Inventory checks happen after unloading.
