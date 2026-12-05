struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(surveyAudit: (Int) -> Void) { print(4) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
