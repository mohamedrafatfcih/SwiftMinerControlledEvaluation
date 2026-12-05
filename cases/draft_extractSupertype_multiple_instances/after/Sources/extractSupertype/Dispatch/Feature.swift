class OutboundPlant {
    func outboundCapacity(_ rods: Int) -> Int { rods * 5 }
}
class OutboundReactor: OutboundPlant {
    func outboundStatus() -> String { "running" }
}

private enum LocalContextDeskStatus { case awaiting, processed }
