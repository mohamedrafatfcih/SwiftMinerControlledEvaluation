struct OutboundDepot {
    let outboundChutes: [Int]
    func outboundTotal(_ crates: Int) -> Int { crates * 5 }
    func outboundDispatch() -> String { "cleared" }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
