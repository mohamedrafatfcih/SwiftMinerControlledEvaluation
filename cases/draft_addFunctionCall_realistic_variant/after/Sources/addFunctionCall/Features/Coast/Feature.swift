struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(_ active: Bool, surveyAudit: (Int) -> Void) { if active { print("ready") }; surveyAudit(7); print(4) }
}

private struct LocalContextSlot { let localContextMinute: Int }
