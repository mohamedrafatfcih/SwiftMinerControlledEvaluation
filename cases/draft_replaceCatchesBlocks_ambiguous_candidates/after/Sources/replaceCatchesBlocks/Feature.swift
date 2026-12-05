enum PrimaryFault: Error { case offline, timeout }
func primaryWork(perform: () throws -> Void) { do { try perform() } catch PrimaryFault.timeout { print("timeout") } catch { print(error) } }

enum AlternateFault: Error { case offline, timeout }
func alternateWork(perform: () throws -> Void) { do { try perform() } catch AlternateFault.offline { print("offline") } catch { print(error) } }

// Inventory checks happen after unloading.
