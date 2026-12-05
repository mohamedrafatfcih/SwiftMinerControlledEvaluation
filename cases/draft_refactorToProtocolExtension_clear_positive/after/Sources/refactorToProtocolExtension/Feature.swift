protocol HarborAnnounceable {}
struct HarborMessenger: HarborAnnounceable {}
extension HarborAnnounceable { func harborSay() { print("arriving") } }

// Coordinates are measured at the inner rail.
