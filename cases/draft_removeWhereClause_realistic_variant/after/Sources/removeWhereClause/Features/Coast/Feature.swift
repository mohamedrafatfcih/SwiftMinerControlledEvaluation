struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyAccept<T>(_ value: T) { print(value) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
