struct SurveyWorkflow {
    let surveyBatchLimit = 18
    final class SurveyLease { var surveyRemaining = 2; deinit { print(surveyRemaining) } }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
