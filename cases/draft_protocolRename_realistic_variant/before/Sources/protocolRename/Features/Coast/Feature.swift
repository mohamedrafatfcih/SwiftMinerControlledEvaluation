protocol SurveyCatalog { func surveyFind(_ key: String) -> Int? }

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
