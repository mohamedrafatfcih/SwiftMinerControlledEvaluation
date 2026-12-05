enum PrimaryFault: Error { case offline, timeout }
func primaryWork(perform: () throws -> Void) { do { try perform() } catch { print(error) } }

enum AlternateFault: Error { case offline, timeout }
func alternateWork(perform: () throws -> Void) { do { try perform() } catch { print(error) } }

// Coordinates are measured at the inner rail.
