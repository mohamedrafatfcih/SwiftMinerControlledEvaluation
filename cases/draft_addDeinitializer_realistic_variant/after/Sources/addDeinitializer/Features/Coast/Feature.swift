struct SurveyWorkflow {
    let surveyBatchLimit = 18
    final class SurveyLease { var surveyRemaining = 2; deinit { print(surveyRemaining) } }
}

private struct LocalContextSlot { let localContextMinute: Int }
