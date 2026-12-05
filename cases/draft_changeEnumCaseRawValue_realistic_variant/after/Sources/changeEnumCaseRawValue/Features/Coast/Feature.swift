struct SurveyWorkflow {
    let surveyBatchLimit = 18
    enum SurveyScale: Int { case low = 7; case high = 11 }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
