struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyRefresh() async { print("cache") }
}

private struct LocalContextSlot { let localContextMinute: Int }
