protocol SurveySupplier { associatedtype Key: Hashable; associatedtype Payload }

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
