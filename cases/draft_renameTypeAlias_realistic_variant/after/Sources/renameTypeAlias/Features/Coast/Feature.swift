struct SurveyWorkflow {
    let surveyBatchLimit = 18
    typealias SurveyCoordinate = (row: Int, column: Int)
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
