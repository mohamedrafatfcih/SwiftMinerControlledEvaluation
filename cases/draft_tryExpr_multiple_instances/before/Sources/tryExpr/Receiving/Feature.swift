func inboundWork(_ path: String, open: (String) throws -> Void, verify: (String) throws -> Void) throws { try open(path) }
