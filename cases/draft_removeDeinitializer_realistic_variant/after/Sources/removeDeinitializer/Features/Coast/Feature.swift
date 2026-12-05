struct SurveyWorkflow {
    let surveyBatchLimit = 18
    final class SurveyLease { var surveyRemaining = 2 }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
