struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(_ path: String, open: (String) throws -> Void, verify: (String) throws -> Void) throws { try verify(path) }
}

private struct LocalContextSlot { let localContextMinute: Int }
