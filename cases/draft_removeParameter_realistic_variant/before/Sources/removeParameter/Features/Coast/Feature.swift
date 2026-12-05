struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyPulse(intensity: Int, duration: Int = 1) { print(intensity) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
