struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyLimit(_ value: Int) -> Int { if value > 2, value < 8 { return 1 }; return 2 }
}

private struct LocalContextSlot { let localContextMinute: Int }
