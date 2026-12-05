final class PrimaryReservation { let primaryTicket = 2; deinit { print(primaryTicket); print("closed") } }

final class AlternateReservation { let alternateTicket = 2; deinit { print(alternateTicket) } }

// Coordinates are measured at the inner rail.
