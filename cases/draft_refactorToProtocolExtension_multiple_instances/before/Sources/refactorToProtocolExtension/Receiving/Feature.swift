protocol InboundAnnounceable {}
struct InboundMessenger: InboundAnnounceable { func inboundSay() { print("arriving") } }
