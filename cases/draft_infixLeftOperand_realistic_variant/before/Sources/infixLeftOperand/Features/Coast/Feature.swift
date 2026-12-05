struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(_ a: Int, _ b: Int, _ c: Int) -> Int { return a + b }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
