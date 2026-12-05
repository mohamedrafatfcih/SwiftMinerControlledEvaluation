protocol OutboundSupplier { associatedtype Key: Hashable; associatedtype Payload }

private enum LocalContextDeskStatus { case awaiting, processed }
