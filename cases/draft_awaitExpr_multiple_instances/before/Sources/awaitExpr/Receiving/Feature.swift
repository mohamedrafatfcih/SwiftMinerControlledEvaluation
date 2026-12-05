func inboundWork(deliver: () async -> Void, collect: () async -> Void) async { await deliver() }
