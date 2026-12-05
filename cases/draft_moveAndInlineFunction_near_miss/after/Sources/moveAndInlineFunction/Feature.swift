struct SignalOrbit {
    func signalRead(_ angle: Int) -> Int { return SignalMath.signalProject(angle + 2) }
}
struct SignalMath {
    static func signalProject(_ angle: Int) -> Int { let half = angle / 2; return half + 4 }
}

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
