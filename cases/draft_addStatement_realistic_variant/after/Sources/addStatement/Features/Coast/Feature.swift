struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(_ shouldLog: Bool) { if shouldLog { print(7) }; print(6) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
