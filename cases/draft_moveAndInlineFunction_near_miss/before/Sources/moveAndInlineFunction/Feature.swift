struct SignalOrbit {
    func signalRead(_ angle: Int) -> Int { return SignalMath.signalProject(angle) }
}
struct SignalMath {
    static func signalProject(_ angle: Int) -> Int { let half = angle / 2; return half + 4 }
}

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
