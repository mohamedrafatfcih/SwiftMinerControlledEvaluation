protocol OutboundAnnounceable {}
struct OutboundMessenger: OutboundAnnounceable {}
extension OutboundAnnounceable { func outboundSay() { print("arriving") } }

private func localContextDispatchNote() { print("holding") }
