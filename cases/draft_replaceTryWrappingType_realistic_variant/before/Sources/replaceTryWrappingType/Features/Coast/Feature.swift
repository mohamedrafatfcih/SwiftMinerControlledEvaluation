struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(open: () throws -> Int) { _ = try? open() }
}

private struct LocalContextSlot { let localContextMinute: Int }
