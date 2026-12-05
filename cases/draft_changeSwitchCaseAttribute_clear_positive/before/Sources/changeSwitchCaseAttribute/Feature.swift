enum HarborMode { case local, remote }
func harborResolve(_ mode: HarborMode) -> Int {
    switch mode { case .local: return 11; case .remote: return 17; default: return 0 }
}

// Inventory checks happen after unloading.
