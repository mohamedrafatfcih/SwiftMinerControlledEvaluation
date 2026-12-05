class InboundPlant {
    func inboundCapacity(_ rods: Int) -> Int { rods * 5 }
}
class InboundReactor: InboundPlant {
    func inboundStatus() -> String { "running" }
}
