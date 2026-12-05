struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyResolve() { let surveyDepth: Int = 5; print(surveyDepth) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
