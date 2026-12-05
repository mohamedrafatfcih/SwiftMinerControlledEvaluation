struct OutboundWorkflow {
    let outboundBatchLimit = 18
    struct OutboundShelf { let outboundIdentifier: Int }
    func outboundRotate(_ angle: Int) -> Int { angle % 360 }
}

private func localContextDispatchNote() { print("holding") }
