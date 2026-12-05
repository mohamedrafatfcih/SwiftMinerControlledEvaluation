struct OutboundWorkflow {
    let outboundBatchLimit = 18
    enum OutboundFault: Error { case offline, timeout }
    func outboundWork(perform: () throws -> Void) { do { try perform() } catch OutboundFault.offline { print("offline") } catch { print(error) } }
}

private func localContextDispatchNote() { print("holding") }
