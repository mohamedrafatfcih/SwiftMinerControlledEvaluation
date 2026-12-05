struct OutboundDepot {
    func outboundDispatch() -> String { "cleared" }
}
struct OutboundDepotRouting {
    let outboundChutes: [Int]
    func outboundTotal(_ crates: Int) -> Int { crates * 5 }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
