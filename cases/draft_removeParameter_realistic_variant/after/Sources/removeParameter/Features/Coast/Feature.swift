struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyPulse(intensity: Int) { print(intensity) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
