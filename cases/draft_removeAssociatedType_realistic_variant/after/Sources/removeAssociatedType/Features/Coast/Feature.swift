protocol SurveySupplier { associatedtype Key: Hashable }

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
