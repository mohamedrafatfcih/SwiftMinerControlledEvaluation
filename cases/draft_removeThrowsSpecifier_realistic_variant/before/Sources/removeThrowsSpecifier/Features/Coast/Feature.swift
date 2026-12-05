struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyDecode() throws { print("decode") }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
