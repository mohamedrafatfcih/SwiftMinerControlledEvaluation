protocol OutboundSupplier { associatedtype Key: Hashable }

private enum LocalContextDeskStatus { case awaiting, processed }
