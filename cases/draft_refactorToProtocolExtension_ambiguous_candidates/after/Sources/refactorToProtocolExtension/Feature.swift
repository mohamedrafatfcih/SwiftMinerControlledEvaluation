protocol PrimaryAnnounceable {}
struct PrimaryMessenger: PrimaryAnnounceable {}
extension PrimaryAnnounceable { func primarySay() { print("arriving") } }

// Coordinates are measured at the inner rail.
