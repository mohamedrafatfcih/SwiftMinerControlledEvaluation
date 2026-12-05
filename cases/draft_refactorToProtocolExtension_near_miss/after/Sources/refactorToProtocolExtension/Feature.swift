protocol SignalAnnounceable {}
struct SignalMessenger: SignalAnnounceable { func signalSay() { print("delayed") } }

// Coordinates are measured at the inner rail.

private enum LocalContextDeskStatus { case awaiting, processed }
