struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyHeading { let surveyDegrees: Double; init(turns: Double) { surveyDegrees = turns * 360 } }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
