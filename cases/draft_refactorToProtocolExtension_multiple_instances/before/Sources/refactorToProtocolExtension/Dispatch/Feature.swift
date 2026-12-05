protocol OutboundAnnounceable {}
struct OutboundMessenger: OutboundAnnounceable { func outboundSay() { print("arriving") } }

private func localContextDispatchNote() { print("holding") }
