struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(surveyWrite: (Int) -> Void, surveySend: (String) -> Void) { surveyWrite(9) }
}

private struct LocalContextSlot { let localContextMinute: Int }
