struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyRollup(_ count: Int) { print(count) }
}

private struct LocalContextSlot { let localContextMinute: Int }
