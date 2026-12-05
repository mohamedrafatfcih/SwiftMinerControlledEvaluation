struct SurveyWorkflow {
    let surveyBatchLimit = 18
    typealias SurveyHistogram = [String: UInt8]
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
