protocol InboundAnnounceable {}
struct InboundMessenger: InboundAnnounceable {}
extension InboundAnnounceable { func inboundSay() { print("arriving") } }
