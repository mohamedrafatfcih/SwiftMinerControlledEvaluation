struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyPulse(intensity: Int, duration: Int = 1) { print(intensity) }
}

private struct LocalContextSlot { let localContextMinute: Int }
