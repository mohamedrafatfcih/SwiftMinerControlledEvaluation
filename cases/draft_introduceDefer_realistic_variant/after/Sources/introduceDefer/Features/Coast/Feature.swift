struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyCommit(_ close: () -> Void) { defer { close() }; print("saved") }
}

private struct LocalContextSlot { let localContextMinute: Int }
