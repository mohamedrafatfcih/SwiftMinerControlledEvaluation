protocol SignalAnnounceable {}
struct SignalMessenger: SignalAnnounceable { func signalSay() { print("arriving") } }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
