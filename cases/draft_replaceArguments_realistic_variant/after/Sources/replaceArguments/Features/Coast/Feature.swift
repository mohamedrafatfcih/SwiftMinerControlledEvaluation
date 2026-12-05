struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork() { print(9, separator: "|") }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
