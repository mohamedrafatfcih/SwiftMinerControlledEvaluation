struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyShelf { let surveyIdentifier: Int }
    enum SurveyExposure { case shade, sun }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
