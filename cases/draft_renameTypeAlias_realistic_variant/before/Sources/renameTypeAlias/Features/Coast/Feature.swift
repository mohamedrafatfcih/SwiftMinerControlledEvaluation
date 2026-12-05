struct SurveyWorkflow {
    let surveyBatchLimit = 18
    typealias SurveyTile = (row: Int, column: Int)
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
