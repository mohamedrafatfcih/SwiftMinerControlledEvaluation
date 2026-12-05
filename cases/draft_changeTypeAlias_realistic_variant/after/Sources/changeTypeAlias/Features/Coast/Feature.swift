struct SurveyWorkflow {
    let surveyBatchLimit = 18
    typealias SurveyHistogram = [String: UInt16]
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
