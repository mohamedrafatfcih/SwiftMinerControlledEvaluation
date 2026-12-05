protocol SurveyEventBus { associatedtype Event: Equatable & Sendable }

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
