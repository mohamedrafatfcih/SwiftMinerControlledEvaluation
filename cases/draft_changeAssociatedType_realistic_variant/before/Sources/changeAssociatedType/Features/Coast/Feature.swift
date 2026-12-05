protocol SurveyEventBus { associatedtype Event: Equatable }

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
