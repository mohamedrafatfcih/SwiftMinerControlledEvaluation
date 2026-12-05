protocol SurveySupplier { associatedtype Key: Hashable; associatedtype Payload }

private struct LocalContextSlot { let localContextMinute: Int }
