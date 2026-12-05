struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyCommit(_ close: () -> Void) { print("saved"); close() }
}

private struct LocalContextSlot { let localContextMinute: Int }
