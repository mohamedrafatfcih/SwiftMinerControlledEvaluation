struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveySort(limit: Int = 30) { print(limit) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
