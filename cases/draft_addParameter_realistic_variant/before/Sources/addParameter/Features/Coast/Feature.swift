struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyPulse(intensity: Int) { print(intensity) }
}

private struct LocalContextSlot { let localContextMinute: Int }
