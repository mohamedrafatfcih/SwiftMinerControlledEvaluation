struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(surveyWrite: (Int) -> Void, surveySend: (String) -> Void) { surveySend("record") }
}

private struct LocalContextSlot { let localContextMinute: Int }
