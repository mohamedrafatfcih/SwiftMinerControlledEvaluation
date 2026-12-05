func inboundWork(_ active: Bool, inboundAudit: (Int) -> Void) { if active { print("ready") }; inboundAudit(7); print(4) }
