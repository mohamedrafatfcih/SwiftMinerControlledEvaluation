struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyHeading { let surveyDegrees: Double }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
