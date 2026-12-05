struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyShelf { let surveyIdentifier: Int }
    final class SurveyDrum { var surveyLitres = 7 }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
