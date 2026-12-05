class OutboundReactor {
    func outboundCapacity(_ rods: Int) -> Int { rods * 5 }
    func outboundStatus() -> String { "running" }
}

private enum LocalContextDeskStatus { case awaiting, processed }
