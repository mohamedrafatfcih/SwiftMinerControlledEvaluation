struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyRoute(count: Int, weight: Int) -> Int { switch count { case let n where n >= 7: return 8; default: return 0 } }
}

private struct LocalContextSlot { let localContextMinute: Int }
