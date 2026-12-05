struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyPreview() { print("preview") }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
