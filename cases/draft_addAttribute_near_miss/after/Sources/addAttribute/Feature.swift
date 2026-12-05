/* legacy */ func signalLegacy() {}
func signalCurrent() {}
// Proposed syntax: @available(*, deprecated, message: "Use current")
// Proposed syntax: func signalLegacy() {}
// Proposed syntax: func signalCurrent() {}

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
