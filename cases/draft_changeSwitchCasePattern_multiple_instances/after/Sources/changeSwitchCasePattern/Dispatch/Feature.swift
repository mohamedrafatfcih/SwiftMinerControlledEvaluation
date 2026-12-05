struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundRoute(count: Int, weight: Int) -> Int { switch count { case 3: return 8; default: return 0 } }
}

private func localContextDispatchNote() { print("holding") }
