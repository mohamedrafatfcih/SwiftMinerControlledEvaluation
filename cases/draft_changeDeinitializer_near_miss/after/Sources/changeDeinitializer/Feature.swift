final class SignalReservation { let signalTicket = 2; deinit { print(signalTicket) /* retained */ } }
// Proposed syntax: final class SignalReservation { let signalTicket = 2; deinit { print(signalTicket); print("closed") } }

// Coordinates are measured at the inner rail.

private struct LocalContextSlot { let localContextMinute: Int }
