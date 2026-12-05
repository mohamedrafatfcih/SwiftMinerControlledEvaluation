struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyDrive(_ work: () async -> Void) reasync { await work() }
}

private struct LocalContextSlot { let localContextMinute: Int }
