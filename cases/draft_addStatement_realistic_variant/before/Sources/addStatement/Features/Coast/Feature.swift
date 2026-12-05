struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(_ shouldLog: Bool) { print(6) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
