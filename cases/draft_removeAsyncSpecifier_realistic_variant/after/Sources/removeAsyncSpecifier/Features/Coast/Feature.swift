struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyRefresh() { print("cache") }
}

private struct LocalContextSlot { let localContextMinute: Int }
