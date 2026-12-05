struct SurveyWorkflow {
    let surveyBatchLimit = 18
    private func surveyPreview() { print("preview") }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
