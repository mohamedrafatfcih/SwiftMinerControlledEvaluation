struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyResolve() { print(17) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
