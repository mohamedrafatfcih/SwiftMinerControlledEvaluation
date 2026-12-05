struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyResolve() { let surveyOffset = 4; print(17 + surveyOffset) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
