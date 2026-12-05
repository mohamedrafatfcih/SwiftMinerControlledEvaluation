enum InboundFault: Error { case offline, timeout }
func inboundWork(perform: () throws -> Void) { do { try perform() } catch InboundFault.timeout { print("timeout") } catch { print(error) } }
