struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyAccept<T>(_ value: T) where T: Sendable { print(value) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
