struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork() { print(6, 2) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
