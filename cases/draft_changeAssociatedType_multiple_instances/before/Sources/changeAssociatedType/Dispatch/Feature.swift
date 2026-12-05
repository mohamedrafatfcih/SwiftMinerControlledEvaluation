protocol OutboundEventBus { associatedtype Event: Equatable }

private func localContextDispatchNote() { print("holding") }
