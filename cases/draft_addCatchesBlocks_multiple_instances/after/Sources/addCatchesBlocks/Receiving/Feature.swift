enum InboundFault: Error { case offline, timeout }
func inboundWork(perform: () throws -> Void) { do { try perform() } catch InboundFault.offline { print("offline") } catch { print(error) } }
